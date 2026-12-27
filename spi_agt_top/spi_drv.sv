class spi_drv extends uvm_driver #(spi_transaction);
`uvm_component_utils(spi_drv)
   virtual spi_if.SPIDRV_MP vif;
   spi_agt_cfg m_cfg;
   bit[7:0] ctrl;
   bit cpol,cpha,lsb;
   function new(string name="spi_drv",uvm_component parent);
      super.new(name,parent);
   endfunction

   function void build_phase(uvm_phase phase);
      if(!uvm_config_db#(spi_agt_cfg)::get(this,"","spi_agt_cfg",m_cfg))
          `uvm_fatal(get_type_name(),"Cannot get config class from config_db. Have u set it?")
   endfunction

   function void connect_phase(uvm_phase phase);
      vif=m_cfg.vif;
   endfunction

   task run_phase(uvm_phase phase);
      forever 
      begin
         seq_item_port.get_next_item(req);
         send_to_dut(req);
         seq_item_port.item_done();
      end
   endtask
   
   task send_to_dut(spi_transaction xtn);
      if(!uvm_config_db#(bit[7:0])::get(this,"","bit[7:0]",ctrl))
         `uvm_fatal(get_type_name(),"cannot get control register information, have u set it?")
      cpha=ctrl[2];
      cpol=ctrl[3];
      lsb=ctrl[0];
      if(!cpha)
         vif.spidr_cb.miso_i<=xtn.miso_i[lsb ? 0:7];
      wait(!vif.spidr_cb.ss_o);
      for(int i=(cpha ? 0 : 1); i < 8; i++)
      begin
         if(cpol^cpha)
            @(posedge vif.spidr_cb.sclk_o);
         else
            @(negedge vif.spidr_cb.sclk_o);
         vif.spidr_cb.miso_i<=xtn.miso_i[lsb ? i : (7 - i)];
      end
      `uvm_info(get_type_name(),$sformatf("The spi transaction driven is %0s",xtn.sprint),UVM_LOW)
      m_cfg.spi_drv_cnt++;
   endtask
   
   function void report_phase(uvm_phase phase);
      `uvm_info(get_type_name(),$sformatf("The no. of data driven:%0d",m_cfg.spi_drv_cnt),UVM_LOW)
   endfunction
endclass




