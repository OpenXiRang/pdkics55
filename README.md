<div align="center">

<h1>pdkics55</h1>

<a href="https://github.com/OpenXiRang/xrspec"><img alt="spec" src="https://img.shields.io/badge/spec-v2.0.0-4C6A92?style=flat-square"></a>
<img alt="kind" src="https://img.shields.io/badge/kind-target-5E81AC?style=flat-square">
<a href="LICENSE-MIT"><img alt="MIT" src="https://img.shields.io/badge/MIT-5E81AC?style=flat-square"></a>
<a href="LICENSE-APACHE"><img alt="Apache-2.0" src="https://img.shields.io/badge/Apache--2.0-6D8CB5?style=flat-square"></a>
<a href="LICENSE-MULAN"><img alt="MulanPSL-2.0" src="https://img.shields.io/badge/MulanPSL--2.0-8FC6D6?style=flat-square"></a>

<sub>ICS55 (55nm) TechABI target provider, macro metadata, and PriceABI calibration package for OpenXiRang.</sub>

</div>

<hr>

### Capabilities

`provides`: `tech.sram`, `tech.pad`, `tech.clk`, `tech.pwr`, `tech.phy`, `tech.flow`.

### PriceABI Calibration

- **Entries**: `120/120` measured packages (`price/pdkics55.yaml`, `sta: true`, `100 MHz` corner, `WNS`/`TNS`/`Fmax` measured across all 12 silicon domains including partitioned `ipsec/pqc` at `233.1 MHz`).
- **Views**: `hwsrc/Ics55Tech.bsv` (SRAM, IO Pad, Clock, Power, and PHY sockets) and `ics55/*.yaml` (standard cell, SRAM/ROM compiler, `PLL_TOP`, DDR PHY, and IO cell facts).

### Physical Signoff

- `pnr/gpio/receipt.yaml` (`mkGpioWrap_16`, `ecc 0.1.0a12` `rtl2gds` @ `50 MHz`): `gpio_Harden.gds` (`20,524` B), `829` cells, `2,112.04 um^2`, post-RCX setup `WNS=19.004 ns` (`Fmax=1004 MHz`), hold `WNS=0.254 ns`, 0 DRC, LVS clean.
- `pnr/rvcore/receipt.yaml` (`mkRvcoreBare_0`, `ecc 0.1.0a12` `rtl2gds` @ `50 MHz`, `MET2..MET5`): `22,141` cells, `46,069.52 um^2`, `13/13` post-RCX STA corners with `TNS=0.0` (`TYP_25` `Fmax=198 MHz`, `MAX_125/Cworst` `Fmax=97 MHz`), `iLVS` `0` open / `0` short, `iDRC` `0` violations, `rvcore_022_drc.gds` (`63,269,488` B, `459.8 x 460.4 um^2`).
- `designs/{soc_mcu,soc_thesis}`: full-chip multi-corner signoff packages verified in `asic-mcmm-signoff`.

### Usage

```console
$ ran lint pdkics55
$ ran test pdkics55
$ ran build <target> --target pdkics55
```

<hr>

### License

Licensed under [MIT](LICENSE-MIT), [Apache-2.0](LICENSE-APACHE), or [MulanPSL-2.0](LICENSE-MULAN).
