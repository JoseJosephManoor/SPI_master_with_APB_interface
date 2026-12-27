module shift_reg_tb;
//APB Clock
reg pclk;
//Active low asynchronous reset signal
reg preset_n;
//slave select (active low clock)
reg ss_i;
//indicates transfer of data (MOSI DATA) from shift register to data register
reg receive_data_i;
//indicates the transfer of data from data register to shift register
reg send_data_i;
//master in slave out
reg miso_i;
//clock polarity
reg cpol_i;
//clock phase
reg cpha_i;
//lsb first enable
reg lsfbe_i;
//miso receive flag posedge
//reg miso_receive_sclk_i;
//miso receive flag negedge
//reg miso_receive_sclk0_i;
//mosi send flag posedge
//reg mosi_send_sclk_i;
//mosi send flag negedge
//reg mosi_send_sclk0_i;
//MOSI data register from data register to shift register
reg[7:0] data_mosi_i;
//master output slave input
wire mosi_o;
// MISO data from shift register
wire[7:0] data_miso_o;

// internal registers
// Holds the outgoing 8-bit data to shift on MOSI
wire[7:0] shift_register;
//Collects incoming 8-bit data from MISO
wire[7:0] temp_reg;
//3-Bit counters for MOSI shifting (LSB-first/MSB-first)
wire[2:0] count, count1;
//3-Bit counters for MISO shifting (LSB-first/MSB-first)
wire[2:0] count2, count3;


//BAUD GENERATOR input and output list
//SPI stop in wait mode
reg spiswai_i;
//SPI mode(run, wait and stop)
reg[1:0] spi_mode_i;
//SPI baud rate selection bits
reg[2:0] spr_i;
//SPI baud rate preselection bit
reg[2:0] sppr_i;
//flag to indicate when to recieve the miso data when both cphase and cpol are
//high or low
wire miso_receive_sclk;
//flag to indicate when to recieve the miso data when either cphase or cpol is
//high 
wire miso_receive_sclk0;
//flag to indicate when to send mosi data when both cpol and cphase are high
//or low
wire mosi_send_sclk;
//flag to indicate when to send mosi data when either cpol or cphase are high
wire mosi_send_sclk0;
//sclock from baudrate generator
wire sclk_o;
//instantiating baud generator to generate flags as per sclk
spi_baud_generator m1(
.pclk(pclk),
.preset_n(preset_n),
.cpol_i(cpol_i),
.cpha_i(cpha_i),
.spi_mode_i(spi_mode_i),
.spiswai_i(spiswai_i),
.spr_i(spr_i),
.sppr_i(sppr_i),
.ss_i(ss_i),
.sclk_o(sclk_o),
.miso_receive_sclk_o(miso_receive_sclk),
.miso_receive_sclk0_o(miso_receive_sclk0),
.mosi_send_sclk_o(mosi_send_sclk),
.mosi_send_sclk0_o(mosi_send_sclk0)
);

//unit under test(shift_reg)
shift_reg uut(pclk, preset_n, ss_i, receive_data_i, send_data_i, miso_i, cpol_i, cpha_i, lsfbe_i, miso_receive_sclk, miso_receive_sclk0, mosi_send_sclk, mosi_send_sclk0, data_mosi_i, mosi_o, data_miso_o);

//assigning internal registers of shift reg
assign shift_register = uut.shift_register;
assign temp_reg = uut.temp_reg;
assign count = uut.count;
assign count1 = uut.count1;
assign count2 = uut.count2;
assign count3 = uut.count3;

//clock generation
initial
begin
	pclk = 1'b0;
	forever #10 pclk = ~pclk;
end

//reset task
task reset_low;
begin
	@(negedge pclk)
	preset_n = 1'b0;
	@(negedge pclk)
	preset_n =1'b1;
end
endtask

//initialize all inputs task
task initialize;
begin
	@(negedge pclk)
	{spi_mode_i,spr_i,sppr_i,cpol_i,cpha_i,lsfbe_i,send_data_i,receive_data_i,spiswai_i} = 0;
	{miso_i,data_mosi_i} = 0;
	ss_i = 1;
end
endtask

//task stimulus for giving values at which baud generator operates
task stimulus;
//special purpose register to control baud rate
input[2:0] spr,sppr;
//creating reusable stimulous for different cpol and cphase
input cpol,cpha;
begin
	@(negedge pclk)
	//assigning input values for cpol and cphase
	cpol_i=cpol;	
	cpha_i=cpha;
	//assigning input values for spr_i and sppr_i
	spr_i=spr;
	sppr_i=sppr;
	//other conditions for baudgenerator and shift register to work
	spi_mode_i=2'b00;
	spiswai_i=1'b0;
end
endtask

//send stimulus for PISO(MOSI)
task send_stimulus;
//To load data to shift register
input[7:0] data_out_i;
//lsb enable input
input lsbe;
begin
	//Starting data transfer
	@(negedge pclk)
	send_data_i=1'b1;
	data_mosi_i=data_out_i;
	lsfbe_i=lsbe;
	//ending send data
	@(negedge pclk);
	send_data_i=1'b0;
	ss_i=1'b0;
end
endtask

//receive stimulus for SIPO(MISO)
task receive_stimulus;
input[7:0] data_in_i;
input lsbe;
integer i;
begin
	lsfbe_i=lsbe;
	wait(~ss_i);
	for(i = 7;i >= 0;i = i - 1)
	begin
		@(negedge sclk_o)
		miso_i=data_in_i[i];
	end
	@(negedge sclk_o)
	miso_i=0;
	receive_data_i=1;
	@(negedge sclk_o)
	receive_data_i=0;
	
end
endtask

initial 
begin
	initialize;
	reset_low;
	stimulus(3'b001,3'b000,1,1);
	send_stimulus(8'h1a,1);
	receive_stimulus(8'h9a,1);
end

initial
#2000 $finish;
endmodule


