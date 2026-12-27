class env_tb_cfg extends uvm_object;
bit has_spi=1;
bit has_apb=1;
apb_agt_cfg apb_cfgh[];
spi_agt_cfg spi_cfgh[];
int no_of_apb;
int no_of_spi;
`uvm_object_utils(env_tb_cfg)
function new(string name="env_tb_cfg");
   super.new(name);
endfunction
endclass
