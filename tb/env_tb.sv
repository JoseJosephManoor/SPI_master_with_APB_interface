class env_tb extends uvm_env;
`uvm_component_utils(env_tb)
spi_agt_top spi_top;
apb_agt_top apb_top;
env_tb_cfg m_cfg;
virtual_sequencer vseqrh;
function new(string name="env_tb",uvm_component parent);
   super.new(name,parent);
endfunction
function void build_phase(uvm_phase phase);
  if(!uvm_config_db #(env_tb_cfg)::get(this,"","env_tb_cfg",m_cfg))
      `uvm_fatal("CONFIG","cannot get() m_cfg from uvm_config_db. Have you set() it")
  if(m_cfg.has_spi)
  begin
     spi_top=spi_agt_top::type_id::create("spi_top",this);
  end
  if(m_cfg.has_apb)
  begin
    apb_top=apb_agt_top::type_id::create("apb_top",this); 
  end
  vseqrh=virtual_sequencer::type_id::create("vseqrh",this); 
endfunction

function void connect_phase(uvm_phase phase);
   if(m_cfg.has_spi)
      foreach(spi_top.agth[i])
         vseqrh.spi_seqrh[i]=spi_top.agth[i].seqrh;
   if(m_cfg.has_apb)
      foreach(apb_top.agth[i])
         vseqrh.apb_seqrh[i]=apb_top.agth[i].seqrh;
endfunction
endclass
