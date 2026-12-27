`define SPI_APB_DATA_WIDTH 8
`define SPI_REG_WIDTH 8
`define SPI_APB_ADDR_WIDTH 3
interface spi_if(input bit clock);
//   logic preset_n;
 //  logic pwrite_i;
 //  logic psel_i;
 //  logic [`SPI_APB_ADDR_WIDTH-1:0] paddr_i;
 //  logic penable_i;
 //  logic [`SPI_REG_WIDTH-1:0] pwdata_i;
   logic miso_i;

   logic ss_o;
   logic sclk_o;
   logic spi_interrupt_request_o;
   logic mosi_o;
  // logic [`SPI_APB_DATA_WIDTH-1:0] prdata_o;
  // logic pslverr_o;
  // logic pready_o;

 //  modport DUV_MP(input clock, preset_n,pwrite_i,psel_i,paddr_i,penable_i,pwdata_i,miso_i,output ss_o,sclk_o,spi_interrupt_request_o,mosi_o,prdata_o,pslverr_o,pready_o);
/*
   clocking apbdr_cb @(posedge clock);
      default input #1 output #1;
      input prdata_o, spi_interrupt_request_o, pslverr_o, pready_o;
      output preset_n, pwrite_i, psel_i, paddr_i, penable_i, pwdata_i;
   endclocking
*/
   clocking spidr_cb @(posedge clock);
      default input #1 output #1;
      input spi_interrupt_request_o,ss_o, sclk_o,mosi_o;
      output miso_i;
   endclocking
  /*
   clocking apbmon_cb @(posedge clock);
      default input #1 output #1;
      input prdata_o, spi_interrupt_request_o, pslverr_o, pready_o,preset_n, pwrite_i, psel_i, paddr_i, penable_i, pwdata_i;
   endclocking
   */
   clocking spimon_cb @(posedge clock);
      default input #1 output #1;
      input ss_o, sclk_o, mosi_o, miso_i,spi_interrupt_request_o;
   endclocking
  // modport APBDRV_MP(clocking apbdr_cb);
   modport SPIDRV_MP(clocking spidr_cb);
  // modport APBMON_MP(clocking apbmon_cb);
   modport SPIMON_MP(clocking spimon_cb);
endinterface
