class spi_transaction extends uvm_sequence_item;
`uvm_object_utils(spi_transaction)
rand bit[7:0] miso_i;
logic sclk_o;
logic ss_o;
logic[7:0] mosi_o;
logic spi_interrupt_request_o;
function new(string name="spi_transaction");
super.new(name);
endfunction
virtual function void do_print(uvm_printer printer);
   super.do_print(printer);
   printer.print_field("MISO",this.miso_i,8,UVM_BIN);
   printer.print_field("MOSI",this.mosi_o,8,UVM_BIN);
   printer.print_field("SS_O",this.ss_o,1,UVM_BIN);
   printer.print_field("SPI_INTERRUPT_REQUEST_O",this.spi_interrupt_request_o,1,UVM_BIN);
endfunction

endclass
