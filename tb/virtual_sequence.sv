class virtual_sequence extends uvm_sequence;
`uvm_object_utils(virtual_sequence)
`uvm_declare_p_sequencer(virtual_sequencer)

apb_seqr apb_seqrh[];
spi_seqr spi_seqrh[];
apb_seqs apb_seqh;
spi_seqs spi_seqh;
env_tb_cfg m_cfg;
function new(string name="virtual_sequence");
   super.new(name);
endfunction

task pre_body();
   if(!uvm_config_db #(env_tb_cfg)::get(null,get_full_name(),"env_tb_cfg",m_cfg))
      `uvm_fatal(get_type_name(),"Cannot get config class. Have you set it?")
   if(m_cfg.has_spi)
   begin 
      spi_seqrh=new[m_cfg.no_of_spi];
      foreach(spi_seqrh[i])
         spi_seqrh[i]=p_sequencer.spi_seqrh[i];
   end
   
   if(m_cfg.has_apb)
   begin
      apb_seqrh=new[m_cfg.no_of_apb];
      foreach(apb_seqrh[i])
         apb_seqrh[i]=p_sequencer.apb_seqrh[i];
   end

endtask

virtual function void make_seqs();
   apb_seqh=apb_seqs::type_id::create("apb_seqh");
   spi_seqh=spi_seqs::type_id::create("spi_seqh");
endfunction

task body();
begin
   rd_seqs rd_seqsh;
   rd_seqsh=rd_seqs::type_id::create("rd_seqsh");
   make_seqs();
   fork
   if(m_cfg.has_apb)
      foreach(apb_seqrh[i])
         apb_seqh.start(apb_seqrh[i]);
   if(m_cfg.has_spi)
      foreach(spi_seqrh[i])
      begin
         
         spi_seqh.start(spi_seqrh[i]);

      end 
   join
   #200; 
   if(m_cfg.has_apb) 
      foreach(apb_seqrh[i])
         rd_seqsh.start(apb_seqrh[i]);
   #100;
end
endtask
endclass

class v_cpol0_cpha0_lsb_seqs extends virtual_sequence;
`uvm_object_utils(v_cpol0_cpha0_lsb_seqs)
function new(string name="v_cpol0_cpha0_lsb_seqs");
   super.new(name);
endfunction   

function void make_seqs();
   apb_seqh=cpol0_cpha0_lsb_seqs::type_id::create("apb_seqh");
   spi_seqh=miso_seqs::type_id::create("spi_seqh");
endfunction
endclass

class v_cpol0_cpha1_lsb_seqs extends virtual_sequence;
`uvm_object_utils(v_cpol0_cpha1_lsb_seqs)
function new(string name="v_cpol0_cpha1_lsb_seqs");
   super.new(name);
endfunction   

function void make_seqs();
   apb_seqh=cpol0_cpha1_lsb_seqs::type_id::create("apb_seqh");
   spi_seqh=miso_seqs::type_id::create("spi_seqh");
endfunction
endclass

class v_cpol1_cpha0_lsb_seqs extends virtual_sequence;
`uvm_object_utils(v_cpol1_cpha0_lsb_seqs)
function new(string name="v_cpol1_cpha0_lsb_seqs");
   super.new(name);
endfunction   

function void make_seqs();
   apb_seqh=cpol1_cpha0_lsb_seqs::type_id::create("apb_seqh");
   spi_seqh=miso_seqs::type_id::create("spi_seqh");
endfunction
endclass

class v_cpol1_cpha1_lsb_seqs extends virtual_sequence;
`uvm_object_utils(v_cpol1_cpha1_lsb_seqs)
function new(string name="v_cpol1_cpha1_lsb_seqs");
   super.new(name);
endfunction   

function void make_seqs();
   apb_seqh=cpol1_cpha1_lsb_seqs::type_id::create("apb_seqh");
   spi_seqh=miso_seqs::type_id::create("spi_seqh");
endfunction
endclass

class v_cpol0_cpha0_msb_seqs extends virtual_sequence;
`uvm_object_utils(v_cpol0_cpha0_msb_seqs)
function new(string name="v_cpol0_cpha0_msb_seqs");
   super.new(name);
endfunction   

function void make_seqs();
   apb_seqh=cpol0_cpha0_msb_seqs::type_id::create("apb_seqh");
   spi_seqh=miso_seqs::type_id::create("spi_seqh");
endfunction
endclass

class v_cpol0_cpha1_msb_seqs extends virtual_sequence;
`uvm_object_utils(v_cpol0_cpha1_msb_seqs)
function new(string name="v_cpol0_cpha1_msb_seqs");
   super.new(name);
endfunction   

function void make_seqs();
   apb_seqh=cpol0_cpha1_msb_seqs::type_id::create("apb_seqh");
   spi_seqh=miso_seqs::type_id::create("spi_seqh");
endfunction
endclass

class v_cpol1_cpha0_msb_seqs extends virtual_sequence;
`uvm_object_utils(v_cpol1_cpha0_msb_seqs)
function new(string name="v_cpol1_cpha0_msb_seqs");
   super.new(name);
endfunction   

function void make_seqs();
   apb_seqh=cpol1_cpha0_msb_seqs::type_id::create("apb_seqh");
   spi_seqh=miso_seqs::type_id::create("spi_seqh");
endfunction
endclass

class v_cpol1_cpha1_msb_seqs extends virtual_sequence;
`uvm_object_utils(v_cpol1_cpha1_msb_seqs)
function new(string name="v_cpol1_cpha1_msb_seqs");
   super.new(name);
endfunction   

function void make_seqs();
   apb_seqh=cpol1_cpha1_msb_seqs::type_id::create("apb_seqh");
   spi_seqh=miso_seqs::type_id::create("spi_seqh");
endfunction
endclass

class v_rst_seqs extends virtual_sequence;
`uvm_object_utils(v_rst_seqs)
function new(string name="v_rst_seqs");
   super.new(name);
endfunction   

function void make_seqs();
   apb_seqh=rst_seqs::type_id::create("apb_seqh");
   spi_seqh=miso_seqs::type_id::create("spi_seqh");
endfunction

task body();
   make_seqs();
   apb_seqh.start(apb_seqrh[0]);   
endtask
endclass

class v_low_data_seqs extends virtual_sequence;
`uvm_object_utils(v_low_data_seqs)
function new(string name="v_low_data_seqs");
   super.new(name);
endfunction   

function void make_seqs();
   apb_seqh=apb_low_seqs::type_id::create("apb_seqh");
   spi_seqh=miso_low_seqs::type_id::create("spi_seqh");
endfunction
endclass

class v_low_power_seqs extends virtual_sequence;
`uvm_object_utils(v_low_power_seqs)
function new(string name="v_low_power_seqs");
   super.new(name);
endfunction   

function void make_seqs();
   apb_seqh=low_power_seqs::type_id::create("apb_seqh");
   spi_seqh=miso_seqs::type_id::create("spi_seqh");
endfunction
endclass
