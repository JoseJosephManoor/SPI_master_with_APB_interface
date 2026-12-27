class apb_transaction #(parameter DATA_WIDTH=8,parameter ADDR_WIDTH=3) extends uvm_sequence_item;
`uvm_object_param_utils(apb_transaction#(DATA_WIDTH,ADDR_WIDTH))
rand bit preset_n;
rand bit pwrite_i;
rand bit psel_i;
rand bit [ADDR_WIDTH-1:0] paddr_i;
rand bit penable_i;
rand bit [DATA_WIDTH-1:0] pwdata_i;
logic [DATA_WIDTH-1:0] prdata_o;
logic pslverr_o;
logic pready_o;
function new(string name="apb_transaction");
super.new(name);
endfunction
constraint valid_addr{pwrite_i ->{paddr_i inside{[0:2],5};}
                      (!pwrite_i) ->{paddr_i inside{[0:3],5};}}
constraint reset_count{preset_n dist{0:=1,1:=99};}
function void do_print(uvm_printer printer);
   printer.print_field("PRESET",this.preset_n,1,UVM_BIN);
   printer.print_field("PWRITE",this.pwrite_i,1,UVM_BIN);
   printer.print_field("PSEL",this.psel_i,1,UVM_BIN);
   printer.print_field("PADDR",this.paddr_i,ADDR_WIDTH,UVM_HEX);
   printer.print_field("PWDATA",this.pwdata_i,DATA_WIDTH,UVM_BIN);
   printer.print_field("PRDATA",this.prdata_o,DATA_WIDTH,UVM_BIN);
   printer.print_field("PSLVERR",this.pslverr_o,1,UVM_BIN);
endfunction

endclass
