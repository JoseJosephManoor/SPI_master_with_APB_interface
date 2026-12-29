class apb_drv extends uvm_driver #(apb_trans);
`uvm_component_utils(apb_drv)
apb_agt_cfg m_cfg;
virtual apb_if.APBDRV_MP vif;
function new(string name="apb_drv",uvm_component parent);
   super.new(name,parent);
endfunction
function void build_phase(uvm_phase phase);
   if(!uvm_config_db#(apb_agt_cfg)::get(this,"","apb_agt_cfg",m_cfg))
      `uvm_fatal(get_type_name(),"Cannot get config class from config_db. Have you set it?")
endfunction

function void connect_phase(uvm_phase phase);
   vif=m_cfg.vif;
endfunction

task run_phase(uvm_phase phase);
   vif.apbdr_cb.preset_n<=1'b0;
   repeat(2) @(vif.apbdr_cb);
   vif.apbdr_cb.preset_n<=1'b1;
   forever
   begin
      seq_item_port.get_next_item(req);
      send_to_dut(req);
      seq_item_port.item_done();
   end
endtask

task send_to_dut(apb_transaction xtn);
    @(vif.apbdr_cb); 
   vif.apbdr_cb.psel_i<=1'b1;
   vif.apbdr_cb.penable_i<=1'b0;
   vif.apbdr_cb.pwrite_i<=xtn.pwrite_i;
   vif.apbdr_cb.paddr_i<=xtn.paddr_i;
   if(xtn.pwrite_i)
      vif.apbdr_cb.pwdata_i<=xtn.pwdata_i;
   @(vif.apbdr_cb);
   vif.apbdr_cb.penable_i<=1'b1;
   @(vif.apbdr_cb);
   wait(vif.apbdr_cb.pready_o);
   if(!xtn.pwrite_i)
      xtn.prdata_o=vif.apbdr_cb.prdata_o;
   `uvm_info(get_type_name(),$sformatf("The transaction driven is: %0s",xtn.sprint()),UVM_MEDIUM)
    m_cfg.apb_drv_cnt++;
    vif.apbdr_cb.psel_i<=1'b0;
    vif.apbdr_cb.penable_i<=1'b0;    
endtask

function void report_phase(uvm_phase phase);
   `uvm_info(get_type_name(),$sformatf("No. of transactions is driven:%0d",m_cfg.apb_drv_cnt),UVM_MEDIUM)
endfunction
endclass
