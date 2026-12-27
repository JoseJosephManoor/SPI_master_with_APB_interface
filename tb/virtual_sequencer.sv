class virtual_sequencer extends uvm_sequencer;
`uvm_component_utils(virtual_sequencer)
apb_seqr apb_seqrh[];
spi_seqr spi_seqrh[];

env_tb_cfg m_cfg;
function new(string name="virtual_sequencer", uvm_component parent);
   super.new(name, parent);
endfunction
function void build_phase(uvm_phase phase);
    if(!uvm_config_db#(env_tb_cfg)::get(this,"","env_tb_cfg",m_cfg))
        `uvm_fatal(get_type_name(),"cannot get config class. Have you set it?")
    if(m_cfg.has_spi)
    begin
       spi_seqrh=new[m_cfg.no_of_spi];
    end

    if(m_cfg.has_apb)
    begin
       apb_seqrh=new[m_cfg.no_of_apb];
    end
endfunction
endclass
