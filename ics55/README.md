# ics55

Process facts for ICS55 (ICsprout 55nm), as data. Tooling reads these files; nothing
here is a threshold baked into code.

| File | Contents |
| :--: | :-- |
| `cells.yaml` | ICS55 v1 (7T) standard cell areas, flop cost with and without reset, budget and calibration points |
| `cells-9t.yaml` | ICS55 v2 (9T) multi-Vt standard cell libraries (`HVT`/`SVT`/`LVT`) |
| `sram.yaml` | `TMHDSPZ055ABA` SRAM compiler: naming, constraints, area model, factory anchor and unresolved 2.7x conflict |
| `rom.yaml` | `TMVROMZ055AAA` ROM compiler: constraints, options, `.romcode` flow and factory anchor |
| `pll.yaml` | `PLL_TOP` hard macro (`PLL_V02p1`): geometry, divider constraints, views, and verified clock recipes |
| `ddr_phy.yaml` | `55nm-ddr3-ddr2-phy` (`ip-000017`): DFI DDR3/DDR2 PHY metadata and verification status |
| `io.yaml` | ICS55 v1 four functional IO pads (`PBMUX`, `PAR`, `PAR_5`, `PWE`) |
| `io-v2.yaml` | ICS55 v2 `IC055L_GPIO3P3V` IO pads (`PDBSDU`, `PDISDU`, `PANA2`, `POSCX`, power/ESD/filler) |
| `rules.yaml` | Selection rules, MPW/Frame/OSOC templates, shuttles, `kepler-formal` LEC and PHY gaps |
| `wrappers/Ics55PllTop.bsv` | BSV `import "BVI"` wrapper for `PLL_TOP` and 15 us startup lock timer |

Every number carries where it came from and when it was measured. Anything unverified
says so. Public macro packages are hosted under `openecos-projects`
(`icsprout55-pdk`, `ics55_ecos_pll`, `ics55_ecos_sram`, `ics55_ecos_rom`, `55nm-ddr3-ddr2-phy`).
