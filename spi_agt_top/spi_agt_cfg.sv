class spi_agt_cfg extends uvm_object;
`uvm_object_utils(spi_agt_cfg)
virtual spi_if vif;
uvm_active_passive_enum is_active=UVM_ACTIVE;
static int spi_mon_cnt=0;
static int spi_drv_cnt=0;
function new(string name="apb_agt_cfg");
   super.new(name);
endfunction
endclass
