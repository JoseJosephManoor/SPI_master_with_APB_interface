class apb_agt_top extends uvm_env;
`uvm_component_utils(apb_agt_top)
apb_agt agth[];
env_tb_cfg m_cfg;
function new(string name="apb_agt",uvm_component parent);
   super.new(name,parent);
endfunction
function void build_phase(uvm_phase phase);
   if(!uvm_config_db#(env_tb_cfg)::get(this,"","env_tb_cfg",m_cfg))
      `uvm_fatal("CONFIGURE","cANNOT GET CONFIGURE CLASS")
   agth=new[m_cfg.no_of_apb];
   foreach(agth[i])
   begin
      agth[i]=apb_agt::type_id::create($sformatf("agth[%0d]",i),this);
      uvm_config_db #(apb_agt_cfg)::set(this,"*","apb_agt_cfg",m_cfg.apb_cfgh[i]);
   end
endfunction
endclass
