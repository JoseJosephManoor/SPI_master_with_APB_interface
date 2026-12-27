typedef uvm_sequencer #(spi_transaction) spi_seqr;
class spi_agt extends uvm_agent;
   `uvm_component_utils(spi_agt)
    spi_seqr seqrh;
    spi_mon monh;
    spi_drv drvh;
    spi_agt_cfg m_cfg; 
   function new(string name="spi_agt",uvm_component parent);
      super.new(name,parent);
   endfunction
   function void build_phase(uvm_phase phase);
      if(!uvm_config_db#(spi_agt_cfg)::get(this,"","spi_agt_cfg", m_cfg))
          `uvm_fatal("CONFIG","cannot get() m_cfg from uvm_config_db. Have you set() it?") 
      monh=spi_mon::type_id::create("monh",this);
     if(m_cfg.is_active==UVM_ACTIVE)
     begin
        drvh=spi_drv::type_id::create("drvh",this);
        seqrh=spi_seqr::type_id::create("seqrh",this);
     end
   endfunction
   function void connect_phase(uvm_phase phase);
      if(m_cfg.is_active==UVM_ACTIVE)
         drvh.seq_item_port.connect(seqrh.seq_item_export);
   endfunction
endclass
