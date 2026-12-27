# Testbenches

Stimulus-only testbenches for the modules in [`../rtl`](../rtl). They have no assertions or pass/fail messages, so results must be checked by inspecting signals. 

| File | Testbench module | Unit under test |
|---|---|---|
| `spi_master_tb.v` | `spi_master_tb` | `spi_master` | 
| `spi_apb_slave_interface_tb.v` | `apb_slave_interface_tb` | `apb_slave_interface` | 
| `baud_generator_tb.v` | `spi_baud_generator_tb` | `spi_baud_generator` |
| `spi_slave_select_tb.v` | `spi_slave_select_tb` | `spi_slave_select` | 
| `shift_reg_tb.v` | `shift_reg_tb` | `shift_reg` (with `spi_baud_generator`) | 


