class base_test extends uvm_test;
`uvm_component_utils(base_test)
env_tb envh;
env_tb_cfg m_cfg;
apb_agt_cfg apb_cfgh[];
spi_agt_cfg spi_cfgh[];
int no_of_apb=1;
int no_of_spi=1;
int has_spi=1;
int has_apb=1;
virtual_sequence v_seqs;
function new(string name="test_lib",uvm_component parent);
super.new(name,parent);
endfunction
function void build_phase(uvm_phase phase);
  m_cfg=env_tb_cfg::type_id::create("m_cfg");
  if(has_spi)
  begin
     m_cfg.spi_cfgh=new[no_of_spi];
     m_cfg.no_of_spi=no_of_spi;
     spi_cfgh=new[no_of_spi];
     foreach(spi_cfgh[i])
     begin
        spi_cfgh[i]=spi_agt_cfg::type_id::create($sformatf("spi_cfgh[%0d]",i));
        if(!uvm_config_db#(virtual spi_if)::get(this,"","spi_if",spi_cfgh[i].vif))
           `uvm_fatal("CONFIG","CANNOT GET()")
      spi_cfgh[i].is_active=UVM_ACTIVE;
      m_cfg.spi_cfgh[i]=spi_cfgh[i];
     end
  end

  if(has_apb)
  begin
     m_cfg.apb_cfgh=new[no_of_apb];
     apb_cfgh=new[no_of_apb];
     
     m_cfg.no_of_apb=no_of_apb;
     foreach(apb_cfgh[i])
     begin
        apb_cfgh[i]=apb_agt_cfg::type_id::create($sformatf("apb_cfgh[%0d]",i));
        if(!uvm_config_db#(virtual apb_if)::get(this,"","apb_if",apb_cfgh[i].vif))
           `uvm_fatal("CONFIG","CANNOT GET()")
      apb_cfgh[i].is_active=UVM_ACTIVE;
      m_cfg.apb_cfgh[i]=apb_cfgh[i];
     end
  end
  uvm_config_db#(env_tb_cfg)::set(this,"*","env_tb_cfg",m_cfg);
  envh=env_tb::type_id::create("envh",this);
  set_spi_config();
endfunction

function void end_of_elaboration_phase (uvm_phase phase);
  uvm_top.print_topology;
endfunction

virtual function void set_spi_config();
   uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",8'b0000_0000);
endfunction

virtual function void config_seq();
   v_seqs=virtual_sequence::type_id::create("v_seqs");
endfunction

task run_phase(uvm_phase phase);
   phase.raise_objection(this);
   config_seq();
   v_seqs.start(envh.vseqrh);
   #1300;
   phase.drop_objection(this);
endtask
endclass

class cpol0_cpha0_lsb_test extends base_test;
`uvm_component_utils(cpol0_cpha0_lsb_test)
function new(string name="cpol0_cpha0_lsb_test",uvm_component parent);
   super.new(name,parent);
endfunction

function void set_spi_config();
   uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",8'b0000_0001);
endfunction

function void config_seq();
   v_seqs=v_cpol0_cpha0_lsb_seqs::type_id::create("v_seqs");
endfunction
endclass

class cpol0_cpha1_lsb_test extends base_test;
`uvm_component_utils(cpol0_cpha1_lsb_test)
function new(string name="cpol0_cpha1_lsb_test",uvm_component parent);
   super.new(name,parent);
endfunction

function void set_spi_config();
   uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",8'b0000_0101);
endfunction

function void config_seq();
   v_seqs=v_cpol0_cpha1_lsb_seqs::type_id::create("v_seqs");
endfunction
endclass

class cpol1_cpha0_lsb_test extends base_test;
`uvm_component_utils(cpol1_cpha0_lsb_test)
function new(string name="cpol1_cpha0_lsb_test",uvm_component parent);
   super.new(name,parent);
endfunction

function void set_spi_config();
   uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",8'b0000_1001);
endfunction

function void config_seq();
   v_seqs=v_cpol1_cpha0_lsb_seqs::type_id::create("v_seqs");
endfunction
endclass

class cpol1_cpha1_lsb_test extends base_test;
`uvm_component_utils(cpol1_cpha1_lsb_test)
function new(string name="cpol1_cpha1_lsb_test",uvm_component parent);
   super.new(name,parent);
endfunction

function void set_spi_config();
   uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",8'b0000_1101);
endfunction

function void config_seq();
   v_seqs=v_cpol1_cpha1_lsb_seqs::type_id::create("v_seqs");
endfunction
endclass

class cpol0_cpha0_msb_test extends base_test;
`uvm_component_utils(cpol0_cpha0_msb_test)
function new(string name="cpol0_cpha0_msb_test",uvm_component parent);
   super.new(name,parent);
endfunction

function void set_spi_config();
   uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",8'b0000_0000);
endfunction

function void config_seq();
   v_seqs=v_cpol0_cpha0_msb_seqs::type_id::create("v_seqs");
endfunction
endclass

class cpol0_cpha1_msb_test extends base_test;
`uvm_component_utils(cpol0_cpha1_msb_test)
function new(string name="cpol0_cpha1_msb_test",uvm_component parent);
   super.new(name,parent);
endfunction

function void set_spi_config();
   uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",8'b0000_0100);
endfunction

function void config_seq();
   v_seqs=v_cpol0_cpha1_msb_seqs::type_id::create("v_seqs");
endfunction
endclass

class cpol1_cpha0_msb_test extends base_test;
`uvm_component_utils(cpol1_cpha0_msb_test)
function new(string name="cpol1_cpha0_msb_test",uvm_component parent);
   super.new(name,parent);
endfunction

function void set_spi_config();
   uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",8'b0000_1000);
endfunction

function void config_seq();
   v_seqs=v_cpol1_cpha0_msb_seqs::type_id::create("v_seqs");
endfunction
endclass

class cpol1_cpha1_msb_test extends base_test;
`uvm_component_utils(cpol1_cpha1_msb_test)
function new(string name="cpol1_cpha1_msb_test",uvm_component parent);
   super.new(name,parent);
endfunction

function void set_spi_config();
   uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",8'b0000_1100);
endfunction

function void config_seq();
   v_seqs=v_cpol1_cpha1_msb_seqs::type_id::create("v_seqs");
endfunction
endclass

class rst_test extends base_test;
`uvm_component_utils(rst_test)
function new(string name="rst_test",uvm_component parent);
   super.new(name,parent);
endfunction

function void set_spi_config();
   uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",8'b0000_0000);
endfunction

function void config_seq();
   v_seqs=v_rst_seqs::type_id::create("v_seqs");
endfunction
endclass

class low_data_test extends base_test;
`uvm_component_utils(low_data_test)
function new(string name="low_data_test",uvm_component parent);
   super.new(name,parent);
endfunction

function void set_spi_config();
   uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",8'b1111_1100);
endfunction

function void config_seq();
   v_seqs=v_low_data_seqs::type_id::create("v_seqs");
endfunction
endclass


class low_power_test extends base_test;
`uvm_component_utils(low_power_test)
function new(string name="low_power_test",uvm_component parent);
   super.new(name,parent);
endfunction

function void set_spi_config();
   uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",8'b1111_1100);
endfunction

function void config_seq();
   v_seqs=v_low_power_seqs::type_id::create("v_seqs");
endfunction
endclass



