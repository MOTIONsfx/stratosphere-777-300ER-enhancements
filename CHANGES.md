# Changes Made

A record of every change made to this copy of the Stratosphere Studios 777-300ER.
The detailed bug explanations are in `BUGFIXES.md`; this file is the master list.

Summary: **2 areas of work** - 27 bug fixes and 1 new feature (weather radar control page).
All edits are Lua source only. No textures, models or `.acf` files were modified.

---

## At a glance

| Area | Files changed | Status |
|------|---------------|--------|
| Bug fixes | 5 Lua files | Done, all files parse cleanly |
| Weather radar control page | 2 Lua files + `BUGFIXES.md` | Done, page logic tested; in-sim check pending |

---

## 1. Bug fixes

| # | File | Line(s) | Change |
|---|------|---------|--------|
| 1 | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.fms.pages.lua` | 741 | Fixed typo `sfmsModules` -> `fmsModules` (ZFW blank crash) |
| 2 | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.fms.pages.lua` | multiple | Replaced undefined `fmsModule` with `fmsModules[fmsO.id]` (14 "KEY/FUNCTION INOP" crash paths) |
| 3 | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.fms.pages.lua` | multiple | Removed dead writes to non-existent `irsSystem[...]` and `B777DR_fmc_notifications[12]` |
| 4 | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.fms.pages.lua` | 959 | Added nil guard for the never-defined `findILS` (ILS ident entry crash) |
| 5 | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.fms.pages.lua` | 971-976 | Replaced undefined radio datarefs with real `sim/cockpit/radios/...` datarefs |
| 6 | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.20.xt.fms.lua` | 57-60, 80-81 | Declared missing datarefs: `simDR_nav1OBS`, `nav2OBS`, `adf1Freq`, `adf2Freq`, `efis_wxr`, `efis_wxr_fo` |
| 7 | `plugins/xtlua_fms/scripts/B777.20.xt.fms/activepages/B777.fms.pages.efisctl.lua` | 150-152 | EFIS OPTIONS now shows `<SEL>` next to WXR (works via fix #6) |
| 8 | `plugins/SASLFree/data/init/initSubpanelCreator.lua` | 230 | Fixed typo `propportionalOption` -> `proportionalOption` (bottom-pinned popup resize) |
| 9 | `plugins/xtlua/scripts/B777.15.xt.misc/B777.15.xt.misc.lua` | `after_physics()` | Removed a per-frame developer `print` (log spam) |
| 10 | `plugins/xtlua_fms/scripts/B777.20.xt.fms/activepages/B777.fms.pages.departures.lua` | 4 | Removed a stray dataref expression missing its comma (DEPARTURES page crash + row misalignment) |
| 11 | `plugins/xtlua_fms/scripts/B777.20.xt.fms/activepages/B777.fms.pages.eicasctl.lua` | 40-41 | Fixed misspelled handlers `setDisetEicasPagesp`/`ssetEicasPageetDisp` -> `setEicasPage` (L5/R1 crash) |
| 12 | `plugins/xtlua_fms/scripts/B777.20.xt.fms/activepages/B777.fms.pages.initref.lua` | 7-8 | Removed `R6` binding to the unimplemented MAINT page (nil-page crash) |
| 13 | `plugins/SASLFree/data/modules/Custom Module/EICASCHECK/checklists/checklist.lua` | 12, 58, 83, 107 | Fixed text typos: `DECENT`->`DESCENT`, `breifing`->`briefing`, `EMER EOPT`->`EMER EQPT`, `perfrom`->`perform` |
| 14 | `plugins/xtlua_fms/scripts/B777.25.xt.efb/B777.25.xt.efb.lua` | 193-202 | EFB power toggle: removed outer `> 1` guard so the unit can be powered back on from page 0 |
| 15 | `plugins/xtlua_fms/scripts/B777.25.xt.efb/B777.25.xt.efb.lua` | 187-191 | EFB BACK: guard `pages[page]` before reading `.parent` |
| 16 | `plugins/xtlua_fms/scripts/B777.25.xt.efb/B777.25.xt.efb.lua` | 122-127 | EFB `setDref`: write through the dataref wrapper's `__set` instead of a dead local |
| 17 | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.20.xt.fms.lua` | 510-520 | Notification loop: `return` -> `break` so all CDUs are scanned and flags reset |
| 18 | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.20.xt.fms.lua` | 186, 189 | `toDMS`: `> 0` -> `>= 0` so 0° is N/E |
| 19 | `plugins/xtlua_fms/init.lua`, `plugins/xtlua/init.lua` | 196, 205, 214 | Missing-command error now uses `tostring(self.name)` instead of global `name` |
| 20 | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.fms.pages.lua` | 224-227 | `validate()`: map only L/R explicitly, skip center CDU instead of using R's flag |
| 21 | `plugins/libs/utils.lua` | 61-79 | `utils.split` escapes pattern delimiters; `utils.pad` truncates/clamps instead of negative `string.rep` |
| 22 | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.fms.pages.lua` | 801-805 | Guard the never-defined `calc_stab_trim` calls |
| 23 | `plugins/xtlua_fms/scripts/B777.30.xt.simconfig/B777.30.xt.simconfig.lua` | 107 | Comment typo `independant` -> `independent` |
| 24 | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.20.xt.fms.lua` | 178-194 | `toDMS` now computes tenths of a minute directly, carries 60' into degrees, and localizes `prefix` |
| 25 | `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.fms.pages.lua` | 880-882 | Removed per-call debug `print(fmsO.id)` |
| 26 | `plugins/SASLFree/data/modules/Custom Module/eec.lua` | 30-31 | Demand pump handles use `globalPropertyiae(..., 1/2)` instead of `state[0]`/`state[1]` |
| 27 | `plugins/SASLFree/data/modules/Custom Module/{EICASCHECK/eicascheck,autobrk,gear,EICAS/UPPER/eicas}.lua` | various | Fixed 10 SASL dataref type mismatches (`globalPropertyfae`/`i` on int/float mismatched properties) |

---

## 2. Weather radar control page

**Why:** The 777 ND is X-Plane's built-in EFIS map instrument (`EFIS_map_s_HM ND` in
`777.acf`), so X-Plane 12.3+ draws the weather radar itself. The aircraft already had
radar installed in PlaneMaker and a working WXR button, but nothing ever selected a
radar mode, so the ND stayed blank on a cold & dark start. The 3D cockpit has no
weather-radar panel geometry, so the controls live on a CDU page.

### Files changed

| File | Line(s) | Change |
|------|---------|--------|
| `plugins/xtlua_fms/scripts/B777.20.xt.fms/B777.20.xt.fms.lua` | 90-97 | Declared 8 weather-radar dataref pairs (captain + first officer) |
| `.../activepages/B777.fms.pages.efisctl.lua` | 167 | Added bottom-left `<RADAR` entry to EFIS OPTIONS |
| `.../activepages/B777.fms.pages.efisctl.lua` | 196 | Bound EFIS OPTIONS `L6` to the new page |
| `.../activepages/B777.fms.pages.efisctl.lua` | 207-401 | New `WXRCTL152` page: page body, handlers, key map, small page, page count |
| `BUGFIXES.md` | 66-102 | "Added: weather radar control page" section |

### How to use

`INDEX` -> `EFIS OPTIONS` -> bottom-left **`<RADAR`** (or left key 6).
Return with right key 6 (**`EFIS>`**).

```
 1 |  WEATHER RADAR    ND:ON|
 3 |MODE <WX+T>        MODE>|
 5 |GAIN <CAL>        GAIN +|
 7 |TILT <+2.5>       TILT +|
 9 |STAB <ON>      GCS <OFF>|
11 |PWS <OFF>     SCAN <OFF>|
13 |AUTO TILT <ON>     EFIS>|
```

| Key | Action |
|-----|--------|
| L1 / R1 | Radar mode: OFF / TEST / WX / WX+T / MAP / TURB |
| L2 / R2 | Gain down / up (shows `CAL` at 0.95-1.05) |
| L3 / R3 | Antenna tilt down / up |
| L4 / R4 | STAB / GCS toggle |
| L5 / R5 | PWS toggle / multi-scan mode |
| L6 / R6 | Auto-tilt toggle / back to EFIS OPTIONS |

Left CDU controls the captain radar, right CDU the first officer radar. Selecting any
mode other than `OFF` also switches that side's ND display on, so a cold & dark start
needs one selection.

### Requirements

- X-Plane **12.3 or newer** (older versions show the page but the controls do nothing).
- PlaneMaker: `Standard` -> `Viewpoint` -> `General` -> `Map Panel` = `X-Plane`
  for both pilot and copilot.
- Precipitation must be present for returns to appear.

---

## Verification

- All **112 Lua files** parse cleanly with `luaparser`.
- Weather radar page exercised under a real Lua interpreter with stubs:
  - every render is 13 lines x 24 characters;
  - all 12 key actions issue the correct X-Plane commands for both sides;
  - mode and multi-scan wrap in both directions;
  - selecting a live mode turns the ND display on, selecting `OFF` leaves it alone;
  - page degrades safely when the 12.3 datarefs do not exist.

## Still to check in-sim

Cannot launch X-Plane in this environment. Remaining checks:

1. Cold & dark -> CDU `INDEX` -> `EFIS OPTIONS` -> `RADAR`.
2. Cycle `MODE` to `WX+T`; the ND should show the radar sweep (`ND:ON`).
3. Load weather with precipitation; clear air correctly shows nothing.
4. Confirm the EFIS `WXR` button still turns the display off and on.

---

## Not changed (intentionally)

Known gaps left alone because they are dormant code or features that were never
implemented: `calc_stab_trim`, `packL`/`packR`/`trimL`/`trimR`,
`wai`/`eai_l`/`eai_r`, `acarsSystem`, `posreport.lua`.
See `BUGFIXES.md` for details.
