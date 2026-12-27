typedef uvm_sequencer #(apb_trans) apb_seqr;
class apb_agt extends uvm_agent;
   `uvm_component_utils(apb_agt)
    apb_seqr seqrh;
    apb_drv drvh;
    apb_mon monh;
    apb_agt_cfg m_cfg;
    function new(string name="apb_agt",uvm_component parent);
        super.new(name,parent);
    endfunction
    function void build_phase(uvm_phase phase);
       if(!uvm_config_db #(apb_agt_cfg)::get(this,"","apb_agt_cfg",m_cfg))
          `uvm_fatal("CONFIG","cannot get() m_cfg from uvm_config_db.Have you set() it?")
       monh=apb_mon::type_id::create("monh",this);
       if(m_cfg.is_active==UVM_ACTIVE)
       begin
          drvh=apb_drv::type_id::create("drvh",this);
          seqrh=apb_seqr::type_id::create("seqrh",this);   
       end
    endfunction
    function void connect_phase(uvm_phase phase);
       if(m_cfg.is_active) 
          drvh.seq_item_port.connect(seqrh.seq_item_export);
    endfunction
endclass
