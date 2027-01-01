class spi_seqs extends uvm_sequence #(spi_transaction);
`uvm_object_utils(spi_seqs)
function new(string name="spi_seqs");
    super.new(name);
endfunction
endclass

class miso_seqs extends spi_seqs;
`uvm_object_utils(miso_seqs)
function new(string name="miso_seqs");
   super.new(name);
endfunction

task body();
   spi_transaction req=spi_transaction::type_id::create("spi_transaction");
   start_item(req);
   req.randomize();
   finish_item(req);
endtask
endclass

class miso_low_seqs extends spi_seqs;
`uvm_object_utils(miso_low_seqs)
function new(string name="miso_low_seqs");
   super.new(name);
endfunction

task body();
   spi_transaction req=spi_transaction::type_id::create("spi_transaction");
   start_item(req);
   req.randomize() with {miso_i<8'h20;};
   finish_item(req);
endtask
endclass
