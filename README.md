<div align="center">

<h1>pdk</h1>

<a href="https://github.com/Tape-Out/xrspec"><img alt="spec" src="https://img.shields.io/badge/spec-v0.3-4C6A92?style=flat-square"></a>
<a href="LICENSE-MIT"><img alt="MIT" src="https://img.shields.io/badge/MIT-5E81AC?style=flat-square"></a>
<a href="LICENSE-APACHE"><img alt="Apache-2.0" src="https://img.shields.io/badge/Apache--2.0-6D8CB5?style=flat-square"></a>
<a href="LICENSE-MULAN"><img alt="MulanPSL-2.0" src="https://img.shields.io/badge/MulanPSL--2.0-8FC6D6?style=flat-square"></a>

<sub>55nm process design kit metadata, cell libraries, and hard macro wrappers for Tape-Out.</sub>

</div>

<hr>

<h3>Included Views</h3>

<div align="center">
<table>
<tr><th align="center" valign="middle"><small>Component</small></th><th align="center" valign="middle"><small>Description</small></th></tr>
<tr><td align="center" valign="middle"><small><code>ICS55 v1 / v2</code></small></td><td align="center" valign="middle"><small>7-track and 9-track standard cell timing and physical views</small></td></tr>
<tr><td align="center" valign="middle"><small><code>IC055L_GPIO3P3V</code></small></td><td align="center" valign="middle"><small>3.3V digital and analog I/O pad cells</small></td></tr>
<tr><td align="center" valign="middle"><small><code>TMHDSPZ055ABA / TMVROMZ055AAA</code></small></td><td align="center" valign="middle"><small>Compiled 55nm SRAM and ROM memory macro wrappers</small></td></tr>
<tr><td align="center" valign="middle"><small><code>Ics55PllTop.bsv</code></small></td><td align="center" valign="middle"><small>Bluespec wrapper and behavioral model for the 55nm PLL macro</small></td></tr>
<tr><td align="center" valign="middle"><small><code>55nm-ddr3-ddr2-phy</code></small></td><td align="center" valign="middle"><small>DDR2/DDR3 PHY timing and pin integration views</small></td></tr>
</table>
</div>

<hr>

<h3>Usage</h3>

```console
$ ran lint pdk
$ ran build <target> --pdk pdk
```

<hr>

<h3>License</h3>

Licensed under [MIT](LICENSE-MIT), [Apache-2.0](LICENSE-APACHE), or [MulanPSL-2.0](LICENSE-MULAN).
