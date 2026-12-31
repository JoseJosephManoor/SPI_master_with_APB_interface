class scoreboard extends uvm_scoreboard;
`uvm_component_utils(scoreboard)
uvm_tlm_analysis_fifo #(apb_trans) fifo_apbh[];
uvm_tlm_analysis_fifo #(spi_transaction) fifo_spih[];
env_tb_cfg m_cfg;
apb_trans apb_cov_data;
spi_transaction spi_cov_data;
function new(string name="scoreboard", uvm_component parent);
   super.new(name,parent);
   apb_data_coverage=new();
   spi_data_coverage=new();
endfunction
bit[7:0] exp_cr1=4;
bit[7:0] exp_cr2;
bit[7:0] exp_mosi;
bit[7:0] exp_miso;
bit apb_flag, spi_flag;
int pass, fail;
function void build_phase(uvm_phase phase);
   if(!uvm_config_db #(env_tb_cfg) :: get(this,"","env_tb_cfg",m_cfg))
   begin
      `uvm_fatal(get_type_name(),"cannot get config class. have u set it?")
   end
   if(m_cfg.has_apb)
   begin
      fifo_apbh=new[m_cfg.no_of_apb];
      foreach(fifo_apbh[i])
          fifo_apbh[i]=new($sformatf("fifo_apbh[%0d]",i),this);
   end
   if(m_cfg.has_spi)
   begin
      fifo_spih=new[m_cfg.no_of_spi];
      foreach(fifo_spih[i])
          fifo_spih[i]=new($sformatf("fifo_spih[%0d]",i),this);
   end
endfunction

task run_phase(uvm_phase phase);
fork
   forever
   begin
      if(m_cfg.has_apb)
      begin
         foreach(fifo_apbh[i])
         begin
            apb_trans apb_xtn;
            fifo_apbh[i].get(apb_xtn);
            apb_cov_data=apb_xtn;
            apb_data_coverage.sample();
            check_apb(apb_xtn);
         end
      end
   end
   forever 
   begin
      if(m_cfg.has_spi)
      begin
         foreach(fifo_spih[i])
         begin
            spi_transaction spi_xtn;
            fifo_spih[i].get(spi_xtn);
            spi_cov_data=spi_xtn;
            spi_data_coverage.sample();
            check_spi(spi_xtn);
         end
      end
   end
join
endtask

task check_apb(apb_trans xtn);
begin
   if(!xtn.preset_n)
   begin
      exp_cr1 = 4;
      exp_cr2 =0;
      exp_mosi =0;
      exp_miso =0;
      apb_flag=0;
      spi_flag=0;
   end
   else
   begin
      if(xtn.pready_o && xtn.pwrite_i && (xtn.paddr_i==0))
      begin
         exp_cr1=xtn.pwdata_i;
      end
      else if(xtn.pready_o && xtn.pwrite_i && (xtn.paddr_i==1))
      begin
         exp_cr2=xtn.pwdata_i;
      end
      else if(xtn.pready_o && xtn.pwrite_i && (xtn.paddr_i==5) && exp_cr1[4] && !exp_cr2[1])
      begin
         exp_mosi=xtn.pwdata_i;
         spi_flag=1;
      end
      else if(xtn.pready_o && !xtn.pwrite_i && (xtn.paddr_i==5) && exp_cr1[4] && !exp_cr2[1] && apb_flag)
      begin
         compare_check("Verifying Output from APB Slave(prdata_o):Normal operation",exp_miso, xtn.prdata_o);
         apb_flag=0;
      end
      else if(xtn.pready_o && !xtn.pwrite_i && (xtn.paddr_i==5) && exp_cr2[1])
      begin
         compare_check("Verifying Output from APB slave(prdata_o):low power mode",0,xtn.prdata_o);
      end
   end
end
endtask

task check_spi(spi_transaction xtn);
begin
   if(spi_flag)
   begin
      compare_check("Verifying output from SPI slave(mosi_o):Normal operation", exp_mosi, xtn.mosi_o);
      spi_flag=0;
   end
   if(!exp_cr2[1])
   begin
      exp_miso=xtn.miso_i;
      apb_flag=1;
   end
end
endtask

task compare_check(input string name, input logic[7:0] exp,act);
   if(exp==act)
   begin
      pass++;
      `uvm_info(get_type_name(),$sformatf("%0s : Data_match, data=%0h",name, act), UVM_LOW)
   end
   else
   begin
      fail++;
      `uvm_error(get_type_name(),$sformatf("%0s : data_mismatch, Actual:%0h Expected:%0h",name, act, exp))
   end
   
endtask

function void report_phase(uvm_phase phase);
  if(!fail)
    `uvm_info(get_type_name(),$sformatf("Test Passed, Data Matched :%0d",pass), UVM_LOW)
  else
    `uvm_info(get_type_name(),$sformatf("Test Failed, Data Mismatch: %0d Data Match: %0d", fail, pass), UVM_LOW)
endfunction

covergroup apb_data_coverage;
   option.per_instance=1;
   selx: coverpoint apb_cov_data.psel_i{ bins sel={0,1}; }
   enablex:coverpoint apb_cov_data.penable_i{ bins en={0,1}; } 
   resetx:coverpoint apb_cov_data.preset_n{bins reset={0,1};}
   writex:coverpoint apb_cov_data.pwrite_i{bins write={1};
                                            bins read={0};}
   addrx:coverpoint apb_cov_data.paddr_i{bins addr={0,1,2,3,5};}
   errorx:coverpoint apb_cov_data.pslverr_o{bins error={0,1};}
   wdatax:coverpoint apb_cov_data.pwdata_i{bins wdata_low={[8'h00:8'h1f]};
                                          bins wdata_high={[8'h20:8'hff]};}
   rdatax:coverpoint apb_cov_data.prdata_o{bins rdata_low={[8'h00:8'h1f]};
                                           bins rdata_high={[8'h20:8'hff]};}
   readyx:coverpoint apb_cov_data.pready_o{bins ready={0,1};}
   selx_enable:cross selx, enablex;
   selx_enable_ready: cross selx,enablex,readyx;
endgroup

covergroup spi_data_coverage;
   option.per_instance=1;
   slave_select: coverpoint spi_cov_data.ss_o{bins ss={0,1};}
   miso_data: coverpoint spi_cov_data.miso_i{bins miso_low={[8'h00:8'h0f]};
                                             bins miso_high={[8'h20:8'hff]};}
   mosi_data:coverpoint spi_cov_data.mosi_o{bins mosi_low={[8'h00:8'h0f]};
                                            bins mosi_high={[8'h20:8'hff]};}
   spi_interrupt_request: coverpoint spi_cov_data.spi_interrupt_request_o {bins req={0,1};}

endgroup
endclass
