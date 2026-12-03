//...................                  Global Definition list                            ...................//
`define SPI_APB_DATA_WIDTH   8
`define SPI_REG_WIDTH        8
`define SPI_APB_ADDR_WIDTH   3
//...................                   module declaration                              ...................//

module apb_slave_interface_tb;

//...................                    input signal list                              ...................//

reg pclk;                                  //system clock
reg preset_n;                              //active low asynchronous reset
reg[`SPI_APB_ADDR_WIDTH-1:0] paddr_i;      //APB address bus
reg psel_i;				     //APB Slave select signal
reg penable_i;                             //PENABLE indicates thr second and subsequent APB transfer
reg pwrite_i;                             //indicates the write(1) or read(0)
reg [`SPI_REG_WIDTH-1:0] pwdata_i;          //The PWDATA is write data bus
reg ss_i;			             //Slave select(Active low signal)
reg receive_data_i;                        //Indicates the transfer of data(MISO data) from shift register 
					     //to transfer register
reg [`SPI_APB_DATA_WIDTH-1:0] miso_data_i;  //MISO data from shift register
reg tip_i;                                 //Transfer in progress

//...................                    output signal list                             ...................//

wire [`SPI_REG_WIDTH-1:0] prdata_o;        //The PRDATA is read data bus
wire pready_o;                            //PREADY is used to extend an APB transfer by core
wire pslverr_o;                            //PSLVERR is used to indicate transfer error
wire spi_interrupt_request_o;              //SPI interrupt request
wire send_data_o;                          //Indicates the transfer of data(MOSI data) from data register 
					         //to shift register
wire mstr_o;           	                 //Indicates Master(1) and Slave(0)
wire cpol_o;				         //Clock Polarity	
wire cpha_o;                               //clock phase
wire lsbfe_o;                              //LSB first enable
wire spiswai_o;			     //SPI stop in wait mode
wire [`SPI_REG_WIDTH-1:0] mosi_data_o;      //MOSI Data from data register to shift register
wire [1:0] spi_mode_o;                      //SPI Mode(RUN mode, Wait_Mode, Stop Mode)
wire [2:0] spr_o;                           //SPI baud rate selection bit
wire [2:0] sppr_o;                           //SPI Baud Rate preselection bits


 
//                                 instantiate the unit under test                                         //

apb_slave_interface uut(pclk, preset_n, paddr_i, psel_i, penable_i, pwrite_i, pwdata_i, ss_i, receive_data_i, miso_data_i, tip_i, prdata_o, pready_o, pslverr_o, spi_interrupt_request_o, send_data_o, mstr_o, cpol_o, cpha_o, lsbfe_o, spiswai_o, mosi_data_o, spi_mode_o, spr_o,sppr_o);

//                                   clock generation                                                      //
initial begin
   pclk=1'b0;
   forever #10 pclk=~pclk;
end

//                                     reset task                                                         //

task reset;
begin
   preset_n = 0;
   @(posedge pclk)
   preset_n = 1;
end
endtask


//                                       initialize task                                                  //

task initialize;
begin
   paddr_i=0;
   psel_i=0;
   penable_i=0;                            
   pwrite_i=0;                             
   pwdata_i=0;          
   ss_i=1;			             
   receive_data_i=0;                       
   miso_data_i=0;  
   tip_i=1;           
end
endtask

//                                 write values into 3 registers`                                        //

task write_registers(input[7:0] cntrl_reg1, input[7:0] cntrl_reg2, input[7:0] Baud_Reg);
begin

   @(negedge pclk)
   paddr_i=3'b000;
   pwrite_i = 1'b1;
   psel_i=1'b1; //setup state
   penable_i=1'b0;
   pwdata_i= cntrl_reg1;

   @(negedge pclk)
   penable_i=1; //enable state   
   
   @(negedge pclk)
   wait(pready_o)
   penable_i=0; //idle
   psel_i=0;
   
   @(negedge pclk)
   paddr_i=3'b001;
   pwrite_i = 1'b1;
   psel_i=1'b1; //setup state
   penable_i=1'b0;
   pwdata_i= cntrl_reg2;

   @(negedge pclk)
   penable_i=1; //enable state   
   
   @(negedge pclk)
   wait(pready_o)
   penable_i=0; //idle
   psel_i=0;
   @(negedge pclk)
   paddr_i=3'b010;
   pwrite_i = 1'b1;
   psel_i=1'b1; //setup state
   penable_i=1'b0;
   pwdata_i= Baud_Reg;

   @(negedge pclk)
   penable_i=1; //enable state   
   
   @(negedge pclk)
   wait(pready_o)
   penable_i=0; //idle
   psel_i=0;

end
endtask

task read_reg(input[2:0] address);
begin
   @(negedge pclk)
   paddr_i=address;
   pwrite_i=0;
   psel_i=1;
   penable_i=0;
   
   @(negedge pclk)
   penable_i=1;
   
   @(negedge pclk)
   wait(pready_o)
   penable_i=0;
   psel_i=0;
end
endtask

task write_data(input[7:0] data_in);
begin
   @(negedge pclk);

    paddr_i   = 3'b101;
    pwrite_i  = 1'b1;
    psel_i    = 1'b1;
    penable_i = 1'b0;
    pwdata_i  = data_in;

    @(negedge pclk);

    paddr_i   = 3'b101;
    pwrite_i  = 1'b1;
    psel_i    = 1'b1;
    penable_i = 1'b1;
    pwdata_i  = data_in;

    @(negedge pclk);

    wait(pready_o);

    psel_i    = 1'b0;
    penable_i = 1'b0;
end
endtask

initial begin
   initialize;
   reset;
   ss_i=0;
   receive_data_i=1;
   tip_i=1;
   miso_data_i=8'hfa;
   write_registers(8'b0101_1101,8'b0000_0000,8'b0000_0000);
   write_data(8'hAA);
   read_reg(3'b000);
   read_reg(3'b001);
   read_reg(3'b010);
   read_reg(3'b011);
   read_reg(3'b101);
end
initial begin
#5000 $finish;
end
endmodule

