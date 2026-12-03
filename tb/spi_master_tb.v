module spi_master_tb;

reg pclk;
reg preset_n;
reg pwrite_i;
reg psel_i;
reg[2:0] paddr_i;
reg penable_i;
reg[7:0]pwdata_i;
reg miso_i;

wire ss_o;
wire sclk_o;
wire spi_interrupt_request_o;
wire mosi_o;
wire[7:0] prdata_o;
wire pslverr_o;
wire pready_o;

spi_master uut(pclk, preset_n, pwrite_i, psel_i, paddr_i, penable_i, pwdata_i, miso_i, ss_o, sclk_o, spi_interrupt_request_o, mosi_o, prdata_o, pslverr_o, pready_o
);

initial begin
   pclk = 1'b0;
   forever #10 pclk=~pclk;
end

task initialize;
begin
   pwrite_i=0;
   psel_i=0;
   paddr_i=0;
   penable_i=0;
   pwdata_i=0;
   miso_i=0;
end
endtask

task reset;
begin
   @(negedge pclk)
   preset_n=0;
   @(negedge pclk)
   preset_n=1;
end
endtask

task write_reg(input[7:0] cntrl1, cntrl2, baudreg);
begin
   @(negedge pclk)
   paddr_i=3'b000;
   psel_i=1;
   pwrite_i=1;
   pwdata_i=cntrl1;
   @(negedge pclk)
   penable_i=1;
   @(negedge pclk)
   wait(pready_o)
   penable_i=0;
   
   @(negedge pclk)
   paddr_i=3'b001;
   psel_i=1;
   pwrite_i=1;
   pwdata_i=cntrl2;
   @(negedge pclk)
   penable_i=1;
   @(negedge pclk)
   wait(pready_o)
   penable_i=0;
   
   @(negedge pclk)
   paddr_i=3'b010;
   psel_i=1;
   pwrite_i=1;
   pwdata_i=baudreg;
   @(negedge pclk)
   penable_i=1;
   @(negedge pclk)
   wait(pready_o)
   penable_i=0;

end
endtask

task miso_lsb_pos(input[7:0] miso_data_in);
integer i;
begin
   wait(!ss_o)
   for(i=0;i<8;i=i+1)
   begin
      @(negedge sclk_o)
      miso_i=miso_data_in[i];
   end
end
endtask

task write_mosi(input[7:0] mosi_data_in);
begin
  
   @(negedge pclk)
   paddr_i=3'b101;
   psel_i=1;
   pwrite_i=1;
   pwdata_i=mosi_data_in;
   @(negedge pclk)
   penable_i=1;
   @(negedge pclk)
   wait(pready_o)
   penable_i=0; 
end
endtask

task read_reg(input [2:0] address);
begin
   @(negedge pclk)
   paddr_i=address;
   pwrite_i=0;
   psel_i=1;
   @(negedge pclk)
   penable_i=1;
   @(negedge pclk)
   penable_i=0;
end
endtask

initial 
begin
   reset;
   initialize;
   write_reg(8'b1111_1101,8'b0001_0000,8'b0000_0001);
   write_mosi(8'hab);
   miso_lsb_pos(8'haa);
   read_reg(0);
   read_reg(1);
   read_reg(2);
   read_reg(3);
   read_reg(5);
   #10 $stop; 
end
initial
begin
#5000 $finish;
end
endmodule

