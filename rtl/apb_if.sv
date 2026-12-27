`define SPI_APB_DATA_WIDTH 8
`define SPI_REG_WIDTH 8
`define SPI_APB_ADDR_WIDTH 3
interface apb_if(input bit clock);
   logic preset_n;
   logic pwrite_i;
   logic psel_i;
   logic [`SPI_APB_ADDR_WIDTH-1:0] paddr_i;
   logic penable_i;
   logic [`SPI_REG_WIDTH-1:0] pwdata_i;
//   logic miso_i;

//   logic ss_o;
//  logic sclk_o;
//   logic spi_interrupt_request_o;
//   logic mosi_o;
   logic [`SPI_APB_DATA_WIDTH-1:0] prdata_o;
   logic pslverr_o;
   logic pready_o;

// modport DUV_MP(input clock, preset_n,pwrite_i,psel_i,paddr_i,penable_i,pwdata_i,miso_i,output ss_o,sclk_o,spi_interrupt_request_o,mosi_o,prdata_o,pslverr_o,pready_o);

   clocking apbdr_cb @(posedge clock);
      default input #1 output #1;
      input prdata_o, pslverr_o, pready_o;
      output preset_n, pwrite_i, psel_i, paddr_i, penable_i, pwdata_i;
   endclocking
/*
   clocking spidr_cb @(posedge clock);
      default input #1 output #1;
      input sclk_o,ss_o,mosi_o;
      output miso_i;
   endclocking
  */ 
   clocking apbmon_cb @(posedge clock);
      default input #1 output #1;
      input prdata_o, pslverr_o, pready_o,preset_n, pwrite_i, psel_i, paddr_i, penable_i, pwdata_i;
   endclocking
  /* 
   clocking spimon_cb @(posedge clock);
      default input #1 output #1;
      input ss_o, sclk_o, mosi_o, miso_i;
   endclocking*/

  //assertions 

  //to check if pwdata is unknown when trying to write in enable state
  property p1;
     @(posedge clock) disable iff(!preset_n) 
     (psel_i && penable_i && pwrite_i) |-> !$isunknown(pwdata_i);
  endproperty
  
  //to check if prdata is unknown when trying to read data
  property p2;
     @(posedge clock) disable iff(!preset_n) 
     (psel_i && penable_i && !pwrite_i && pready_o) |-> !$isunknown(prdata_o);
  endproperty

  //to check if the fsm is going to enable state from setup state in 1 cycle
  property p3;
     @(posedge clock) disable iff(!preset_n) 
     (psel_i && !penable_i) |=> (psel_i && penable_i);
  endproperty

  //in access state, input signals should be stable until pready is high
  property p4;
     @(posedge clock) disable iff(!preset_n) 
     (psel_i && penable_i) |-> $stable({paddr_i,pwrite_i,pwdata_i}) until pready_o;
  endproperty 
  


   modport APBDRV_MP(clocking apbdr_cb);
 //  modport SPIDRV_MP(clocking spidr_cb);
   modport APBMON_MP(clocking apbmon_cb);
  // modport SPIMON_MP(clocking spimon_cb);
endinterface
