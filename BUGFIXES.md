# Bug Fixes

Simple list of the bugs fixed in this copy of the Stratosphere Studios 777-300ER.

All changes are in the Lua plugins. After the fixes, all 115 Lua files still parse cleanly.

---

## Quick list

| # | What was wrong | File | Fixed |
|---|----------------|------|-------|
| 1 | Typo `sfmsModules` instead of `fmsModules` caused a crash when the ZFW field was left blank | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.fms.pages.lua` | Renamed to `fmsModules` (line 741) |
| 2 | `fmsModule` was undefined, so 14 "KEY/FUNCTION INOP" paths crashed with a nil index | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.fms.pages.lua` | Changed `fmsModules[fmsModule]` to `fmsModules[fmsO.id]` |
| 3 | Code wrote to `irsSystem[...]` and `B777DR_fmc_notifications[12]`, which do not exist | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.fms.pages.lua` | Removed the dead writes |
| 4 | `findILS` is never defined, so entering an ILS ident crashed | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.fms.pages.lua` | Added a nil guard (line 959) |
| 5 | Radio code used undefined datarefs (`simDR_radio_nav_freq_hz`, etc.) | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.fms.pages.lua` | Switched to the real nav/adf datarefs (lines 971-976) |
| 6 | Several datarefs used by the FMS were never declared | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.20.xt.fms.lua` | Added `simDR_nav1OBS`, `nav2OBS`, `adf1Freq`, `adf2Freq`, `efis_wxr` |
| 7 | EFIS OPTIONS never showed `<SEL>` next to WXR | `plugins/xtlua_fms/scripts/B777.20.xt.fms/activepages/B777.fms.pages.efisctl.lua` | Works now because `simDR_efis_wxr` is declared (fix #6) |
| 8 | Typo `propportionalOption` meant bottom-pinned popups did not resize correctly | `plugins/SASLFree/data/init/initSubpanelCreator.lua` | Renamed to `proportionalOption` (line 230) |
| 9 | A developer message was printed every frame | `plugins/xtlua/scripts/B777.15.xt.misc/B777.15.xt.misc.lua` | Removed the `print` from `after_physics()` |
| 10 | A stray dataref expression with no comma made the DEPARTURES page throw `attempt to call a ... value` | `plugins/xtlua_fms/scripts/B777.20.xt.fms/activepages/B777.fms.pages.departures.lua` | Removed the stray line (was also shifting every row down by one) |
| 11 | Two EICAS DISPLAY MODES keys were wired to misspelled handlers (`setDisetEicasPagesp`, `ssetEicasPageetDisp`), so L5/R1 called a `nil` function | `plugins/xtlua_fms/scripts/B777.20.xt.fms/activepages/B777.fms.pages.eicasctl.lua` | Corrected both to `setEicasPage` (lines 40-41) |
| 12 | INIT REF `R6` pointed at `setpage "MAINT"`, but the MAINT page is not loaded, so the next frame indexed a `nil` page | `plugins/xtlua_fms/scripts/B777.20.xt.fms/activepages/B777.fms.pages.initref.lua` | Removed the `R6` binding (label stays, key is now inert) |
| 13 | Checklist text typos | `plugins/SASLFree/data/modules/Custom Module/EICASCHECK/checklists/checklist.lua` | `DECENT`->`DESCENT`, `breifing`->`briefing`, `EMER EOPT`->`EMER EQPT`, `perfrom`->`perform` |
| 14 | EFB power button could switch the unit off but never back on (outer `> 1` guard made the "on" branch unreachable) | `plugins/xtlua_fms/scripts/B777.25.xt.efb/B777.25.xt.efb.lua` | Removed the outer guard; power now toggles on from page 0 |
| 15 | EFB BACK button indexed `pages[page]` without checking it exists (off/AviTab states) | same file | Guard with `pages[B777DR_efb_page]` |
| 16 | EFB `setDref` assigned a local and never wrote the dataref | same file | Calls the dataref wrapper's `__set` |
| 17 | FMS notification scan used `return`, aborting the whole CDU loop and skipping EICAS flag resets | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.20.xt.fms.lua` | `return` -> `break` |
| 18 | `toDMS` put 0° on the S/W hemisphere | same file | `value > 0` -> `value >= 0` |
| 19 | Missing-command error used the undefined global `name` | `plugins/xtlua_fms/init.lua`, `plugins/xtlua/init.lua` | Uses `tostring(self.name)` |
| 20 | `validate()` checked the right CDU's backend flag for the center CDU | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.fms.pages.lua` | Explicit L/R mapping; center CDU skipped |
| 21 | `utils.split` treated the delimiter as a pattern; `utils.pad` errored on over-long strings | `plugins/libs/utils.lua` | Escape delimiter; clamp/truncate pad |
| 22 | `calc_stab_trim` is never defined but was called unguarded | `.../B777.20.xt.fms/B777.fms.pages.lua` | Added `if calc_stab_trim then ... end` guards |
| 23 | Comment typo `independant` | `plugins/xtlua_fms/scripts/B777.30.xt.simconfig/B777.30.xt.simconfig.lua` | `independent` |
| 24 | `toDMS` formatted seconds as the first digit of seconds instead of tenths of a minute, and could print `60` without carrying | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.20.xt.fms.lua` | Computes tenths of a minute directly, carries 60' into degrees, and makes `prefix` local |
| 25 | Debug `print(fmsO.id)` fired on every `setDref` call | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.fms.pages.lua` | Removed the print |
| 26 | EEC read the demand hydraulic pump states with `state[0]` / `state[1]` property names | `plugins/SASLFree/data/modules/Custom Module/eec.lua` | Uses `globalPropertyiae(..., 1)` / `(..., 2)` like the rest of the code |
| 27 | SASL dataref type mismatches (float array reads of int arrays, int read of a float, float read of an int array) | `eicascheck.lua`, `autobrk.lua`, `gear.lua`, `EICAS/UPPER/eicas.lua` | Corrected `globalProperty*` types at 10 locations |

---

## What each fix does

**1. ZFW autofill crash**
When the ZFW field was left blank, the code tried to write to a misspelled variable. Fixed the spelling.

**2. "KEY/FUNCTION INOP" crash**
Fourteen error messages used an undefined variable name. Each would crash when shown. They now use the correct FMS module id.

**3. Dead IRS code**
Removed writes to `irsSystem` (never defined) and `B777DR_fmc_notifications` (does not exist). The real IRS position data (`initIRSLat` / `initIRSLon`) is still saved.

**4. ILS entry crash**
`findILS` has no implementation in this build. Entering an ILS ident now shows "INVALID ENTRY" instead of crashing.

**5. Undefined radio datarefs**
VOR/CRS/ADF entries used dataref names that were never created. They now use the correct `sim/cockpit/radios/...` datarefs.

**6. Missing dataref declarations**
Added the missing nav OBS, ADF, and EFIS weather declarations so the pages that use them no longer read nil.

**7. EFIS WXR `<SEL>`**
The weather line on the EFIS OPTIONS page now shows `<SEL>` when WXR is on (a result of fix #6).

**8. Popup resize typo**
One branch checked a misspelled variable, so it was always false. Bottom-pinned popups now get the right vertical resize offset.

**9. Log spam**
Removed a message that printed on every physics frame.

---

## Not changed (intentionally)

These are known gaps, but they are either dormant code (never loaded) or features that were never implemented, so nothing was invented:

- `calc_stab_trim` (CG-MAC entry) - the UI binding that would call it is commented out.
- `packL` / `packR` / `trimL` / `trimR` and `wai` / `eai_l` / `eai_r` - dead handlers that are never called.
- `acarsSystem` and `posreport.lua` - dormant; their `dofile`s are commented out.

---

## Added: weather radar control page

The 777 ND is X-Plane's own EFIS map instrument (`EFIS_map_s_HM ND` in `777.acf`), so
X-Plane 12.3+ draws weather radar returns on it directly - no plugin rendering needed.
The aircraft already had radar installed in PlaneMaker (`_radar_installed_pilot/copilot 1`)
and a working WXR button, but nothing ever selected a radar mode, so on a cold & dark
start the ND stayed blank.

The panel itself is not modelled in 3D, so the full control set is on a new CDU page.

**Where:** `INDEX` -> `EFIS OPTIONS` -> `RADAR` (left key 6), or
`EFIS OPTIONS` bottom-left `<RADAR`.

**Keys:**

| Key | Action |
|-----|--------|
| L1 / R1 | Radar mode: OFF / TEST / WX / WX+T / MAP / TURB |
| L2 / R2 | Gain down / up (shows `CAL` in the calibrated 0.95-1.05 band) |
| L3 / R3 | Antenna tilt down / up (-15 to +15 degrees) |
| L4 / R4 | STAB / GCS toggle |
| L5 / R5 | PWS toggle / multi-scan mode (OFF/AUTO/PATH/ALL/ELEV) |
| L6 / R6 | Auto-tilt toggle / back to EFIS OPTIONS |

Left and right CDUs control the captain and first officer radars separately.
Selecting any mode other than `OFF` also switches that side's ND radar display on
(the title shows `ND:ON`), so a cold & dark start only needs one selection. The EFIS
**WXR** switch / EFIS OPTIONS `WXR` line still turns the display off and on by itself.
Radar returns only appear where there is precipitation, so use real weather or add
storms if the sky is clear.

**Requires:** X-Plane 12.3 or newer. On older versions the page appears but the
controls do nothing (the radar datarefs/commands do not exist).

**Worth checking in PlaneMaker:** `Standard` -> `Viewpoint` -> `General` -> `Map Panel`
should be set to `X-Plane` for both pilot and copilot (not `None`/legacy). The `.acf`
already has independent tilt enabled, which suggests it is set correctly.
