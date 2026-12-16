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

### Included Views

<div align="center">
<table>
<tr><th align="center" valign="middle"><small>Component</small></th><th align="center" valign="middle"><small>Description</small></th></tr>
<tr><td align="center" valign="middle"><small><code>hwsrc/Ics55Tech.bsv</code></small></td><td align="center" valign="middle"><small>TechABI providers for SRAM, IO Pad, Clock, Power, and PHY sockets</small></td></tr>
<tr><td align="center" valign="middle"><small><code>price/pdkics55.yaml</code></small></td><td align="center" valign="middle"><small>ICS55 PriceABI calibration table (100 MHz corner)</small></td></tr>
<tr><td align="center" valign="middle"><small><code>ics55/*.yaml</code></small></td><td align="center" valign="middle"><small>Standard cell, SRAM/ROM compiler, PLL_TOP, DDR PHY, and IO cell facts</small></td></tr>
</table>
</div>

<hr>

### Usage

```console
$ ran lint pdkics55
$ ran test pdkics55
$ ran build <target> --target pdkics55
```

<hr>

### Physical Signoff (ICS55 55nm)

- `pnr/gpio/receipt.yaml` (`mkGpioWrap_16`, `ecc 0.1.0a12` `rtl2gds` @ `50 MHz`): `gpio_Harden.gds` (`20,524` B, sha256 `ceb7f39416a4`), `829` cells, `2,112.04 um^2`, post-RCX STA `setup WNS=19.004 ns` (`Fmax=1004 MHz`), `hold WNS=0.254 ns`, `LVS`/`DRC`/`postRouteLec`/`Harden` 全通过。
- `pnr/rvcore/receipt.yaml` (`mkRvcoreBare_0`, `ecc 0.1.0a12` `rtl2gds` @ `50 MHz`, `core_util=0.22`, `target_density=0.25`, `MET2..MET5`): `Synthesis` 通过（`22,141` cells，`46,069.52 um^2`），`Floorplan` → `Placement` → `CTS` → `Legalization` → `TimingOpt` → `Route` (`0:1:59`) → `Filler` → `RCX` → `STA` (13/13 corners 零违例，`TYP_25` `Fmax=198 MHz`，`MAX_125/Cworst` `Fmax=97 MHz`) → `iLVS` (`0` open / `0` short) → `iDRC` (`0` violations) 全通过；产出 `rvcore_022_drc.gds` (`63,269,488` B, `459.8 x 460.4 um^2`)。`price/pdkics55.yaml` 已扩展至 `109` 项实测。

<hr>

### License

Licensed under [MIT](LICENSE-MIT), [Apache-2.0](LICENSE-APACHE), or [MulanPSL-2.0](LICENSE-MULAN).
