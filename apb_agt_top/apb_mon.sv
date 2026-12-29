class apb_mon extends uvm_monitor;
   `uvm_component_utils(apb_mon)
   apb_agt_cfg m_cfg;
   virtual apb_if.APBMON_MP vif;
   uvm_analysis_port #(apb_transaction) ap;
   function new(string name="apb_mon",uvm_component parent);
      super.new(name,parent);
      ap=new("ap",this);
   endfunction

   function void build_phase(uvm_phase phase);
      if(!uvm_config_db #(apb_agt_cfg)::get(this,"","apb_agt_cfg",m_cfg))
         `uvm_fatal(get_type_name(),"Cannot get config class, have u set it()?")
   endfunction

   function void connect_phase(uvm_phase phase);
       vif=m_cfg.vif;
   endfunction

   task run_phase(uvm_phase phase);
   forever 
   begin
      collect_data();
   end
   endtask

   task collect_data();
      apb_trans xtn;
      xtn=apb_trans::type_id::create("xtn",this);
      //do @(vif.apbmon_cb);
      //while(!(vif.apbmon_cb.pready_o && vif.apbmon_cb.penable_i));
      @(vif.apbmon_cb);
      wait(vif.apbmon_cb.pready_o && vif.apbmon_cb.penable_i && vif.apbmon_cb.psel_i);
      xtn.preset_n=vif.apbmon_cb.preset_n;
      xtn.pwrite_i=vif.apbmon_cb.pwrite_i;
      xtn.pready_o=vif.apbmon_cb.pready_o;
      xtn.psel_i=vif.apbmon_cb.psel_i;
      xtn.penable_i=vif.apbmon_cb.penable_i;
      xtn.paddr_i=vif.apbmon_cb.paddr_i;
      xtn.pslverr_o=vif.apbmon_cb.pslverr_o;
      if(xtn.pwrite_i)
         xtn.pwdata_i=vif.apbmon_cb.pwdata_i;
      else
         xtn.prdata_o=vif.apbmon_cb.prdata_o;
      ap.write(xtn);
      `uvm_info(get_type_name(),$sformatf("The data monitored is %0s",xtn.sprint),UVM_MEDIUM)
      m_cfg.apb_mon_cnt++;
   endtask  

function void report_phase(uvm_phase phase);
   `uvm_info(get_type_name(),$sformatf("The no. of transactions monitored is:%0d",m_cfg.apb_mon_cnt),UVM_LOW)
endfunction
endclass
