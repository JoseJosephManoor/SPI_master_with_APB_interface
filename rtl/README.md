# RTL

Design source for the SPI master. All sequential logic is clocked by `pclk`, and `preset_n` is an active-low asynchronous reset.

| File | Module | Role |
|---|---|---|
| `spi_master.v` | `spi_master` | Top level that connects the four blocks |
| `spi_apb_slave_interface.v` | `apb_slave_interface` | APB protocol, registers, status, interrupt |
| `baud_generator.v` | `spi_baud_generator` | SCLK and sample/shift flags |
| `spi_slave_select.v` | `spi_slave_select` | Slave select and transfer timing |
| `shift_reg.v` | `shift_reg` | MOSI serialiser and MISO deserialiser |
| `apb_if.sv` | `apb_if` | APB interface used by the UVM testbench |
| `spi_if.sv` | `spi_if` | SPI interface used by the UVM testbench |

## `spi_master` (top level)

| Port | Dir | Width | Description |
|---|---|---|---|
| `pclk` | in | 1 | APB and system clock |
| `preset_n` | in | 1 | Active-low reset |
| `psel_i` | in | 1 | APB select |
| `penable_i` | in | 1 | APB enable |
| `pwrite_i` | in | 1 | 1 = write, 0 = read |
| `paddr_i` | in | 3 | APB address |
| `pwdata_i` | in | 8 | APB write data |
| `prdata_o` | out | 8 | APB read data |
| `pready_o` | out | 1 | APB ready |
| `pslverr_o` | out | 1 | APB error |
| `spi_interrupt_request_o` | out | 1 | Interrupt request |
| `sclk_o` | out | 1 | SPI clock |
| `mosi_o` | out | 1 | Master out, slave in |
| `miso_i` | in | 1 | Master in, slave out |
| `ss_o` | out | 1 | Slave select, active low |

The file also defines `SPI_APB_DATA_WIDTH` (8), `SPI_REG_WIDTH` (8) and `SPI_APB_ADDR_WIDTH` (3). The sub-modules use fixed widths, so changing these macros alone does not resize the design.

## `apb_slave_interface`

- **APB state machine:** `IDLE`, `SETUP`, `ENABLE`. `pready_o` is high in `ENABLE`, which gives one wait state. The master must hold its signals until `pready_o` is high.
- **SPI mode state machine:** `RUN` (`00`), `WAIT` (`01`), `STOP` (`10`).
  - `RUN` goes to `WAIT` when SPE = 0.
  - `WAIT` goes to `STOP` when SPISWAI = 1, otherwise to `RUN` when SPE = 1.
  - `STOP` goes to `RUN` when SPE = 1, otherwise to `WAIT` when SPISWAI = 0.
- **Transmit:** `send_data_o` is raised in run or wait mode when SPIDR equals `pwdata_i` and differs from `miso_data_i`. SPIDR is then cleared.
- **Receive:** SPIDR loads `miso_data_i` when `receive_data_i` is high.
- **Interrupt:** SPIE enables `SPIF or MODF`, SPTIE enables `SPTEF`. With both set, any of the three raises the request.

The register map is in the [main README](../README.md#register-map).

## `spi_baud_generator`

- `BaudRateDivisor_o = (sppr_i + 1) << (spr_i + 1)`
- `sclk_o` toggles every `divisor / 2` cycles while `ss_i` is low, `spiswai_i` is low and the mode is run or wait. Otherwise it rests at the CPOL level.
- It produces one-cycle flags that tell `shift_reg` when to act:

| CPOL, CPHA | MISO sample flag | MOSI shift flag |
|---|---|---|
| 0,0 and 1,1 | `miso_receive_sclk_o` | `mosi_send_sclk_o` |
| 0,1 and 1,0 | `miso_receive_sclk0_o` | `mosi_send_sclk0_o` |



## `spi_slave_select`

- Starts when `send_data_i` is high, with `mstr_i = 1`, mode run or wait, and `spiswai_i = 0`.
- Holds `ss_o` low for `8 * divisor + 1` cycles of `pclk`, just over eight SCLK periods.
- Pulses `receive_data_o` at the end of the transfer.
- `tip_o` (transfer in progress) is `~ss_o`.

## `shift_reg`

- Loads `data_mosi_i` when `send_data_i` is high.
- Shifts out on `mosi_o` and shifts in from `miso_i`, using the flags from the baud generator.
- `lsbfe_i` selects the bit order.
- `data_miso_o` shows the received byte only while `receive_data_i` is high, and is `0x00` otherwise.
