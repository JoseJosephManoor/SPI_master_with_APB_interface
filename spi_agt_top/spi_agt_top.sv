class spi_agt_top extends uvm_env;
`uvm_component_utils(spi_agt_top)
spi_agt agth[];
env_tb_cfg m_cfg;
function new(string name,uvm_component parent);
   super.new(name,parent);
endfunction
function void build_phase(uvm_phase phase);
   if(!uvm_config_db #(env_tb_cfg)::get(this,"","env_tb_cfg",m_cfg))
      `uvm_fatal("CONFIG","cannot get env config class")
   agth=new[m_cfg.no_of_spi];
   foreach(agth[i])
   begin
      agth[i]=spi_agt::type_id::create($sformatf("agth[%0d]",i),this);
      uvm_config_db#(spi_agt_cfg)::set(this,"*","spi_agt_cfg",m_cfg.spi_cfgh[i]);
   end
endfunction
endclass
