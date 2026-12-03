# stratosphere-777-FIXES-AND-IMPROVEMENTS


 Bug Fixes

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
