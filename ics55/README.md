# ics55

Process facts for ICS55 (ICsprout 55nm), as data. Tooling reads these files; nothing
here is a threshold baked into code.

| File | Contents |
| :--: | :-- |
| `cells.yaml` | Standard cell areas, flop cost with and without reset, budget and calibration points |
| `sram.yaml` | SRAM compiler: naming, constraints, area model, option costs, and the unresolved 2.7x conflict |
| `pll.yaml` | `PLL_TOP` hard macro (`PLL_V02p1`): geometry, divider constraints, views, and verified clock recipes |
| `io.yaml` | The four functional IO pads and what they offer a GPIO for free |
| `rules.yaml` | Selection rules derived from the above, including the content-addressable exception |

Every number carries where it came from and when it was measured. Anything unverified
says so. Two entries are currently unresolved: the SRAM area conflict, and the licence
status of the SRAM and PLL macros. Public macro packages are hosted under `openecos-projects`
(`ics55_ecos_pll`, `ics55_ecos_sram`, `ics55_ecos_rom`).
