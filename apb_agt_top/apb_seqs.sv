class apb_seqs extends uvm_sequence#(apb_trans);
`uvm_object_utils(apb_seqs)
int n;
function new(string name="apb_seqs");
   super.new(name);
endfunction
endclass

class cpol0_cpha0_lsb_seqs extends apb_seqs;
`uvm_object_utils(cpol0_cpha0_lsb_seqs)

function new(string name="cpol0_cpha0_lsb_seqs");
   super.new(name);
endfunction

task body();
   apb_trans req=apb_trans::type_id::create("req");
   
   //CR1 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b1111_0001;paddr_i==3'b000;})
   finish_item(req);
   
   //CR2 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0000_0000;paddr_i==3'b001;})
   finish_item(req);
   
   //BR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0001_0001;paddr_i==3'b010;})
   finish_item(req);

   //DR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;paddr_i==3'b101;pwdata_i!=8'h0;})
   finish_item(req);
    
endtask
endclass


class cpol0_cpha1_lsb_seqs extends apb_seqs;
`uvm_object_utils(cpol0_cpha1_lsb_seqs)

function new(string name="cpol0_cpha1_lsb_seqs");
   super.new(name);
endfunction

task body();
   apb_trans req=apb_trans::type_id::create("req");
   
   //CR1 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b1111_0101;paddr_i==3'b000;})
   finish_item(req);
   
   //CR2 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0000_0000;paddr_i==3'b001;})
   finish_item(req);
   
   //BR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0001_0001;paddr_i==3'b010;})
   finish_item(req);

   //DR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;paddr_i==3'b101;pwdata_i!=8'd0;})
   finish_item(req);

endtask
endclass


class cpol1_cpha0_lsb_seqs extends apb_seqs;
`uvm_object_utils(cpol1_cpha0_lsb_seqs)

function new(string name="cpol1_cpha0_lsb_seqs");
   super.new(name);
endfunction

task body();
   apb_trans req=apb_trans::type_id::create("req");
   
   //CR1 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b1111_1001;paddr_i==3'b000;})
   finish_item(req);
   
   //CR2 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0000_0000;paddr_i==3'b001;})
   finish_item(req);
   
   //BR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0001_0001;paddr_i==3'b010;})
   finish_item(req);

   //DR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;paddr_i==3'b101;pwdata_i!=8'd0;})
   finish_item(req);

endtask
endclass


class cpol1_cpha1_lsb_seqs extends apb_seqs;
`uvm_object_utils(cpol1_cpha1_lsb_seqs)

function new(string name="cpol1_cpha1_lsb_seqs");
   super.new(name);
endfunction

task body();
   apb_trans req=apb_trans::type_id::create("req");
   
   //CR1 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b1111_1101;paddr_i==3'b000;})
   finish_item(req);
   
   //CR2 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0000_0000;paddr_i==3'b001;})
   finish_item(req);
   
   //BR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0001_0001;paddr_i==3'b010;})
   finish_item(req);

   //DR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;paddr_i==3'b101;pwdata_i!=8'd0;})
   finish_item(req);
   
endtask
endclass


class cpol0_cpha0_msb_seqs extends apb_seqs;
`uvm_object_utils(cpol0_cpha0_msb_seqs)

function new(string name="cpol0_cpha0_msb_seqs");
   super.new(name);
endfunction

task body();
   apb_trans req=apb_trans::type_id::create("req");
   
   //CR1 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b1111_0000;paddr_i==3'b000;})
   finish_item(req);
   
   //CR2 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0000_0000;paddr_i==3'b001;})
   finish_item(req);
   
   //BR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0001_0001;paddr_i==3'b010;})
   finish_item(req);

   //DR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;paddr_i==3'b101;pwdata_i!=8'd0;})
   finish_item(req);

endtask
endclass


class cpol0_cpha1_msb_seqs extends apb_seqs;
`uvm_object_utils(cpol0_cpha1_msb_seqs)

function new(string name="cpol0_cpha1_msb_seqs");
   super.new(name);
endfunction

task body();
   apb_trans req=apb_trans::type_id::create("req");
   
   //CR1 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b1111_0100;paddr_i==3'b000;})
   finish_item(req);
   
   //CR2 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0000_0000;paddr_i==3'b001;})
   finish_item(req);
   
   //BR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0001_0001;paddr_i==3'b010;})
   finish_item(req);

   //DR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;paddr_i==3'b101;pwdata_i!=8'd0;})
   finish_item(req);
   
endtask
endclass


class cpol1_cpha0_msb_seqs extends apb_seqs;
`uvm_object_utils(cpol1_cpha0_msb_seqs)

function new(string name="cpol1_cpha0_msb_seqs");
   super.new(name);
endfunction

task body();
   apb_trans req=apb_trans::type_id::create("req");
   
   //CR1 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b1111_1000;paddr_i==3'b000;})
   finish_item(req);
   
   //CR2 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0000_0000;paddr_i==3'b001;})
   finish_item(req);
   
   //BR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0001_0001;paddr_i==3'b010;})
   finish_item(req);

   //DR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;paddr_i==3'b101;pwdata_i!=8'd0;})
   finish_item(req);
   
   //Read item
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b0;preset_n==1'b1;paddr_i==3'd5;pwdata_i!=8'h0;})
   finish_item(req);
endtask
endclass


class cpol1_cpha1_msb_seqs extends apb_seqs;
`uvm_object_utils(cpol1_cpha1_msb_seqs)

function new(string name="cpol1_cpha1_msb_seqs");
   super.new(name);
endfunction

task body();
   apb_trans req=apb_trans::type_id::create("req");
   
   //CR1 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b1111_1100;paddr_i==3'b000;})
   finish_item(req);
   
   //CR2 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0000_0000;paddr_i==3'b001;})
   finish_item(req);
   
   //BR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0001_0001;paddr_i==3'b010;})
   finish_item(req);

   //DR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;paddr_i==3'b101;pwdata_i!=8'd0;})
   finish_item(req);
   
endtask
endclass

class apb_low_seqs extends apb_seqs;
`uvm_object_utils(apb_low_seqs)

function new(string name="apb_low_seqs");
   super.new(name);
endfunction

task body();
   apb_trans req=apb_trans::type_id::create("req");
   
   //CR1 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b1111_1100;paddr_i==3'b000;})
   finish_item(req);
   
   //CR2 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0000_0000;paddr_i==3'b001;})
   finish_item(req);
   
   //BR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0001_0001;paddr_i==3'b010;})
   finish_item(req);

   //DR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;paddr_i==3'b101;pwdata_i!=8'd0;pwdata_i<20;})
   finish_item(req);
   
endtask
endclass
class low_power_seqs extends apb_seqs;
`uvm_object_utils(low_power_seqs)

function new(string name="low_power_seqs");
   super.new(name);
endfunction

task body();
   apb_trans req=apb_trans::type_id::create("req");
   
   //CR1 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b1111_1100;paddr_i==3'b000;})
   finish_item(req);
   
   //CR2 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0000_0010;paddr_i==3'b001;})
   finish_item(req);
   
   //BR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0001_0001;paddr_i==3'b010;})
   finish_item(req);

   //DR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;paddr_i==3'b101;pwdata_i!=8'd0;})
   finish_item(req);
   
endtask
endclass

class rst_seqs extends apb_seqs;
`uvm_object_utils(rst_seqs)

function new(string name="rst_seqs");
   super.new(name);
endfunction

task body();
   apb_trans req=apb_trans::type_id::create("req");
   //CR1 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0000_0100;paddr_i==3'b000;})
   finish_item(req);
   
   //CR2 configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0000_0000;paddr_i==3'b001;})
   finish_item(req);
   
   //BR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0000_0000;paddr_i==3'b010;})
   finish_item(req);

   //DR configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b1;preset_n==1'b1;pwdata_i==8'b0000_0000;paddr_i==3'b101;})
   finish_item(req);
   
endtask
endclass


class rd_seqs extends apb_seqs;
`uvm_object_utils(rd_seqs)

function new(string name="rd_seqs");
   super.new(name);
endfunction

task body();
   apb_trans req=apb_trans::type_id::create("req");
   //read configure
   start_item(req);
   assert(req.randomize with {pwrite_i==1'b0;preset_n==1'b1;pwdata_i==8'b0000_0000;paddr_i==3'd5;})
   finish_item(req);
endtask
endclass
