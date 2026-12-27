module top;
import spi_master_pkg::*;
import uvm_pkg::*;
bit clk;
always #5 clk=~clk;

spi_if spi_in(clk);
apb_if apb_in(clk);

spi_master UUT(.pclk(clk),
.preset_n(apb_in.preset_n),
.pwrite_i(apb_in.pwrite_i),
.psel_i(apb_in.psel_i),
.paddr_i(apb_in.paddr_i),
.penable_i(apb_in.penable_i),
.pwdata_i(apb_in.pwdata_i),
.miso_i(spi_in.miso_i),
.ss_o(spi_in.ss_o),
.sclk_o(spi_in.sclk_o),
.spi_interrupt_request_o(spi_in.spi_interrupt_request_o),
.mosi_o(spi_in.mosi_o),
.prdata_o(apb_in.prdata_o),
.pslverr_o(apb_in.pslverr_o),
.pready_o(apb_in.pready_o));
initial begin
uvm_config_db #(virtual spi_if)::set(null,"*","spi_if",spi_in);
uvm_config_db #(virtual apb_if)::set(null,"*","apb_if",apb_in);
run_test();

end
endmodule
