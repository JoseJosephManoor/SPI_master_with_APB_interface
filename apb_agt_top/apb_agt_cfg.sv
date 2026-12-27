class apb_agt_cfg extends uvm_object;
`uvm_object_utils(apb_agt_cfg)
virtual apb_if vif;
uvm_active_passive_enum is_active=UVM_ACTIVE;
static int apb_mon_cnt=0;
static int apb_drv_cnt=0;
function new(string name="apb_agt_cfg");
   super.new(name);
endfunction
endclass
