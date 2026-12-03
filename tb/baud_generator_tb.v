module spi_baud_generator_tb();
//system clock
reg pclk;
//Active low asynchronous reset signal
reg preset_n;
//clock polarity
reg cpol_i;
//SPI stop in wait mode
reg spiswai_i;
//SPI mode(run, wait and stop)
reg[1:0] spi_mode_i;
//SPI baud rate selection bits
reg[2:0] spr_i;
//SPI baud rate preselection bit
reg[2:0] sppr_i;
//Slave select active low signal
reg ss_i;
//serial clock
wire sclk_o;
//Baud rate divisor
wire[11:0] BaudRateDivisor_o;
//clock phase
reg cpha_i;
//flag to indicate when to recieve the miso data when both cphase and cpol are
//high or low
wire miso_receive_sclk_o;
//flag to indicate when to recieve the miso data when either cphase or cpol is
//high 
wire miso_receive_sclk0_o;
//flag to indicate when to send mosi data when both cpol and cphase are high
//or low;
wire mosi_send_sclk_o;
//flag to indicate when to send mosi data when either cpol or cphase are high
wire mosi_send_sclk0_o;
//instantiation of unit under test
spi_baud_generator uut(
pclk,preset_n,cpol_i,spiswai_i,spi_mode_i,spr_i,sppr_i,ss_i,sclk_o,BaudRateDivisor_o,cpha_i,miso_receive_sclk_o,miso_receive_sclk0_o,mosi_send_sclk_o,mosi_send_sclk0_o
);
//clock generation
initial 
begin
	pclk=1'b0;
	forever #5 pclk=~pclk;
end
//initialize input
task initialize;
begin
	{cpol_i,spiswai_i,cpha_i}=0;
	ss_i=1'b1;
end
endtask
//asynchronous low reset task
task reset;
begin
	@(negedge pclk)
	preset_n=1'b0;
	@(negedge pclk)
	preset_n=1'b1;
end
endtask
//stimulus task to load baud rate and cpol and cpha
task automatic stimulus;
//spr and sppr inputs
input [2:0] i,j;
//cpol and cpha
input x,y;
begin 
	@(negedge pclk)
        //to satisfy if condition to generate sclk
	spi_mode_i=2'b01;
	ss_i=1'b0;
	spiswai_i=1'b0;
	//spr and sppr
	spr_i=i;
 	sppr_i=j;
	//cpol and cpha
	cpol_i=x;
	cpha_i=y;
end
endtask

//task run block
initial 
begin:b1
	integer i;
	initialize;
	reset;
	for(i=0;i<4;i=i+1)
	begin
		stimulus(3'b001,3'b001,i[1],i[0]);
		#200;
	end	
	$stop;	
end

initial
$monitor(uut.count_s,uut.pre_sclk_s);


endmodule


	


