# SPI Master with APB Interface

An 8-bit SPI master controller written in Verilog RTL and configured over an APB bus.

This is a Maven Silicon project.

## Features

- APB slave interface with a 3-bit address and 8-bit data
- All four CPOL/CPHA settings are selectable (see [Known issues](#known-issues))
- MSB-first or LSB-first data order
- Programmable SCLK divider, from 2 to 2048
- Automatic slave select for each byte
- Status flags and an interrupt request output
- Run, wait and stop mode state machine

## Block diagram

```mermaid
flowchart LR
    APB[APB bus] <--> IF[apb_slave_interface]
    IF -- cpol, cpha, spr, sppr --> BG[spi_baud_generator]
    IF -- send_data, mstr --> SS[spi_slave_select]
    IF <-- data bytes --> SR[shift_reg]
    BG -- divisor --> SS
    BG -- sample and shift flags --> SR
    SS -- receive_data --> SR
    SS -- receive_data, tip --> IF
    BG --> SCLK([sclk_o])
    SS --> SSO([ss_o])
    SR --> MOSI([mosi_o])
    MISO([miso_i]) --> SR
```

## Repository layout

| Path | Contents |
|---|---|
| [`rtl/`](rtl/) | Design source (top level and four sub-modules) and the APB and SPI interfaces |
| [`stim_tb/`](stim_tb/) | Stimulus testbenches, one per module |
| [`apb_agt_top/`](apb_agt_top/) | UVM APB agent and sequences |
| [`spi_agt_top/`](spi_agt_top/) | UVM SPI agent and sequences |
| [`tb/`](tb/) | UVM environment, scoreboard, virtual sequences and top module |
| [`test/`](test/) | UVM package and tests |

## Register map

| Address | Register | Access | Reset | Description |
|---|---|---|---|---|
| `0x0` | SPICR1 | R/W | `0x04` | Control register 1 |
| `0x1` | SPICR2 | R/W | `0x00` | Control register 2 |
| `0x2` | SPIBR  | R/W | `0x00` | Baud rate register |
| `0x3` | SPISR  | R   | `0x20` | Status register |
| `0x5` | SPIDR  | R/W | `0x00` | Data register |

### SPICR1

| Bit | Name | Function |
|---|---|---|
| 7 | SPIE  | Interrupt enable for SPIF and MODF |
| 6 | SPE   | SPI enable (drives the mode state machine) |
| 5 | SPTIE | Interrupt enable for SPTEF |
| 4 | MSTR  | Master mode. Must be 1 to transfer |
| 3 | CPOL  | SCLK idle level |
| 2 | CPHA  | Clock phase |
| 1 | SSOE  | Slave select output enable. Only affects MODF |
| 0 | LSBFE | 1 = LSB first, 0 = MSB first |

### SPICR2 (write mask `0x1B`)

| Bit | Name | Function |
|---|---|---|
| 4 | MODFEN  | Stored, not used by the logic |
| 3 | BIDIROE | Stored, not used |
| 1 | SPISWAI | Stop in wait mode. Setting it blocks transfers |
| 0 | SPC0    | Stored, not used |

### SPIBR (write mask `0x77`)

| Bits | Name | Function |
|---|---|---|
| 6:4 | SPPR | Baud rate preselection |
| 2:0 | SPR  | Baud rate selection |

```
divisor = (SPPR + 1) * 2^(SPR + 1)
f_SCLK  = f_PCLK / divisor
```

### SPISR

| Bit | Name | Meaning as implemented |
|---|---|---|
| 7 | SPIF  | Data register is not zero |
| 5 | SPTEF | Data register is zero |
| 4 | MODF  | MSTR = 1, SSOE = 0 and `ss_o` is low |

## Working logic

1. Reset with `preset_n` low.
2. Write SPICR1. For example, `0x5C` selects enabled, master, CPOL = 1, CPHA = 1, MSB first.
3. Write SPICR2 with `0x00`.
4. Write SPIBR. For example, `0x01` gives a divisor of 4. Do not leave it at `0x00`.
5. Write the byte to SPIDR. Keep `pwdata_i` unchanged for at least one `pclk` after the write completes, or the transfer does not start.
6. Wait for `ss_o` to go low and then high again.
7. Read SPIDR for the received byte.

## UVM (under development)

The testbench has separate APB and SPI agents, a virtual sequencer, a scoreboard that checks MOSI and MISO data, and functional coverage for both interfaces.

| Test | Covers |
|---|---|
| `cpol<0/1>_cpha<0/1>_lsb_test` | Each SPI mode, LSB first |
| `cpol<0/1>_cpha<0/1>_msb_test` | Each SPI mode, MSB first |
| `rst_test` | Register writes of reset values |

**Next:** a UVM register model (RAL) for register reset and read/write checks.
