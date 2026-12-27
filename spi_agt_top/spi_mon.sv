class spi_mon extends uvm_monitor;
   `uvm_component_utils(spi_mon)
   bit[7:0] ctrl;
   bit cpol,cpha,lsb;
   spi_agt_cfg m_cfg;
   virtual spi_if vif;
   uvm_analysis_port #(spi_transaction) ap;
   int unsigned ibx;
   function new(string name="spi_mon", uvm_component parent);
      super.new(name,parent);
      ap=new("ap",this);
   endfunction

   function void build_phase(uvm_phase phase);
     if(!uvm_config_db #(spi_agt_cfg)::get(this,"","spi_agt_cfg",m_cfg))
         `uvm_fatal(get_type_name(),"Cannot get config class. Have u set it?")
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
      spi_transaction xtn;
      xtn=spi_transaction::type_id::create("xtn");
      if(!uvm_config_db#(bit[7:0])::get(this, "" , "bit[7:0]" , ctrl))
         `uvm_fatal(get_type_name(),"Cannot get control register info from config_db. Have u set it?")
      cpha=ctrl[2];
      cpol=ctrl[3];
      lsb=ctrl[0];
           
      wait(!vif.spimon_cb.ss_o);
      for(int  i = 0; i < 8; i++)
      begin
         if(cpol^cpha)
            @(negedge vif.spimon_cb.sclk_o);
         else
            @(posedge vif.spimon_cb.sclk_o);
         ibx=lsb ? i : (7-i);    
         xtn.miso_i[ibx]=vif.spimon_cb.miso_i;
         xtn.mosi_o[ibx]=vif.spimon_cb.mosi_o;
         xtn.ss_o=vif.spimon_cb.ss_o;
         xtn.spi_interrupt_request_o=vif.spimon_cb.spi_interrupt_request_o;
      end
      ap.write(xtn);
      `uvm_info(get_type_name(),$sformatf("The spi transaction monitored is, %0s", xtn.sprint()), UVM_LOW)
      m_cfg.spi_mon_cnt++;
   endtask

   function void report_phase(uvm_phase phase);
      `uvm_info(get_type_name(),$sformatf("The no of transaction monitored:%0d",m_cfg.spi_mon_cnt),UVM_NONE)
   endfunction
endclass

