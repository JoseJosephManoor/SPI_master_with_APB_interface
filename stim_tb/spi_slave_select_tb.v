module spi_slave_select_tb;
//asynchronous low reset
reg preset_n;
//indicates spi mode
reg[1:0] spi_mode_i;
//master mode enable
reg mstr_i;
//spi wait-in stop control
reg spiswai_i;
//system clock
reg pclk;
//indicates new data is written
reg send_data_i;
//clock divisor for baud rate timing
reg[11:0] BaudRateDivisor_i;
//slave select active low
wire ss_o;
//flag to indicate data reception done
wire receive_data_o;
//Transfer-in progress signal(active high when ss is low)
wire tip_o;
//count value
wire [11:0] count_s;
//instantiation of unit 
spi_slave_select uut( preset_n, spi_mode_i, mstr_i, spiswai_i, pclk, send_data_i, BaudRateDivisor_i, ss_o, receive_data_o, tip_o);
//calling count, an internal register from unit under test
assign count_s=uut.count_s;
//clock generation
initial
begin
	pclk = 1'b0;
	forever #10 pclk = ~pclk;
end
//reset check task
task reset;
	begin
		preset_n = 1'b0;
		@(negedge pclk)
		preset_n = 1'b1;
	end
endtask
//initialization task
task initialize;
	begin
		spi_mode_i = 2'b00;
		{mstr_i,spiswai_i,send_data_i} = 0;
		BaudRateDivisor_i = 2;
	end
endtask
//stimulus task
task stimulus;
//assign i BaudRateDivisor_i value
input [11:0] i;
	begin
		BaudRateDivisor_i = i;
		//all conditions to initiate data transfer
		mstr_i = 1;
		spi_mode_i = 2'b00;
		spiswai_i = 0;
		//asserting send_data_i to start transfer
		@(negedge pclk)
		send_data_i=1;
		//resetting send_data_i
		@(negedge pclk)
		send_data_i=0;
	end
endtask
//running conditions
initial 
begin
	initialize;
	reset;
	stimulus(4);
        #1000;
	$stop;

end

//monitoring count
initial 
begin
	$monitor("count = %d",uut.count_s);
end
endmodule	
	


