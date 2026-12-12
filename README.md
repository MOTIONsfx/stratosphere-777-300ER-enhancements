# stratosphere-777-300ER-enhancement

[![Discord](https://img.shields.io/badge/Discord-community%20chat-5865F2?logo=discord&logoColor=white)](https://discord.gg/9SUeY7FBx)
[![License: CC BY-NC-SA 4.0](https://img.shields.io/badge/License-CC%20BY--NC--SA%204.0-lightgrey.svg)](https://creativecommons.org/licenses/by-nc-sa/4.0/)

A copy of the Stratosphere Studios 777-300ER with **45 high-confidence bug fixes** (42 Lua fixes and 3 flight-model data fixes) and one added **weather radar control page**.

After the fixes, all 114 Lua files still parse cleanly. The aircraft's original `README.md` is untouched.

## Community

Got a question, a bug to report, or an idea for a fix? Drop into the Discord server: **https://discord.gg/9SUeY7FBx**

Issues and pull requests here on GitHub are just as welcome — use whichever you prefer.

## Credits

This is a fan-made fix pack, not the original aircraft. **All credit for the aircraft,
modelling, textures, systems and original code belongs to Stratosphere Studios and their
contributors.**

- **Stratosphere Studios 777-300ER:** https://github.com/Stratosphere-Studios/777-300ER
- Licensed under CC BY-NC-SA 4.0 (see below).

If you enjoy the aircraft, please support and star the original project.

## License

This project is distributed under the **Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (CC BY-NC-SA 4.0)** license. See the [LICENSE](LICENSE) file for the full terms.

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

**10. DEPARTURES page crash**
A stray dataref expression with no comma made the page throw `attempt to call a ... value`. Removing it also stopped every row on the page from being shifted down by one.

**11. EICAS DISPLAY MODES keys**
Two keys were wired to misspelled handlers (`setDisetEicasPagesp`, `ssetEicasPageetDisp`), so they called a `nil` function. Both now use `setEicasPage`.

**12. INIT REF MAINT crash**
`R6` pointed at `setpage "MAINT"`, but the MAINT page is not loaded, so the next frame indexed a `nil` page. The binding is removed; the label stays and the key is now inert.

**13. Checklist text typos**
`DECENT` -> `DESCENT`, `breifing` -> `briefing`, `EMER EOPT` -> `EMER EQPT`, `perfrom` -> `perform`.

**14. EFB power button**
An outer `> 1` guard made the "turn on" branch unreachable, so the EFB could be switched off but never back on. Power now toggles on from page 0.

**15. EFB BACK button**
The button indexed `pages[page]` without checking that the page exists, which could nil-index in the off/AviTab states. It now guards `pages[B777DR_efb_page]`.

**16. EFB `setDref` dead write**
It assigned a local variable and never wrote the dataref. It now calls the dataref wrapper's `__set`.

**17. FMS notification loop**
A `return` inside the per-CDU loop aborted the whole function, so remaining CDU messages were not scanned and the EICAS FMC flags were not reset. Changed to `break`.

**18. `toDMS` 0-degree hemisphere**
A coordinate of exactly 0 was formatted as S/W. `value > 0` is now `value >= 0`, so 0 is N/E.

**19. Missing-command error message**
The error used the undefined global `name`, producing a nil-concatenation error instead of the intended message. It now uses `tostring(self.name)`.

**20. `validate()` center CDU**
The center CDU checked the right CDU's "not in database" backend flag. L/R are now mapped explicitly and the center CDU is skipped.

**21. `utils.split` / `utils.pad`**
`split` treated the delimiter as a Lua pattern; it now escapes it. `pad` errored on strings longer than the target width; it now truncates and clamps instead.

**22. `calc_stab_trim` guards**
`calc_stab_trim` is never defined but was called unguarded from live `setdata` code. The calls are now guarded so a future CG-MAC binding cannot crash.

**23. Comment typo**
`independant` -> `independent` in the simconfig comment.

**24. `toDMS` coordinate formatting**
The old code turned leftovers into seconds and then printed only the first digit of the seconds, which is not the same as tenths of a minute, and it could produce `60` without carrying into degrees. It now computes tenths of a minute directly and carries 60 minutes into the next degree. `prefix` is also local instead of leaking globally.

**25. Debug print in `setDref`**
`print(fmsO.id)` ran on every value entry. Removed.

**26. EEC demand pump lookup**
The EEC read `Strato/777/hydraulics/pump/demand/state[0]` and `[1]` as property names. The dataref is a 1-based array, so both reads returned nothing and the EEC thought the pumps were always off. It now uses `globalPropertyiae(..., 1)` and `(..., 2)`, matching the rest of the code.

**27. SASL dataref type mismatches**
Ten places declared a property with the wrong type: float array reads of integer arrays (hydraulic pressure and pump failures), a `globalPropertyi` read of a float (`autobrake_pos`), and a float-array read of an integer array (`windows_tgt`). Corrected the accessors so the systems read the values they actually create.

**28. Flap/slat secondary-mode inhibit**
The "both engines below 50% N2" check read engine 1 twice instead of engines 1 and 2. It now compares both engines, so the secondary flap/slat mode engages correctly.

**29. Hydraulic temperature update rate**
The update gate was inverted (`>=` instead of `<=`), so temperatures were recomputed every physics frame instead of every 0.5 s, heating and cooling far too fast. Corrected.

**30. Brake accumulator load**
The load total called `get()` on plain numeric brake targets, which does not return a usable value. It now sums the numbers directly.

**31. Nose gear retraction speed**
The nose gear stepping formula used the main gear actuator pressure. It now uses the nose gear's own actuator pressure.

**32. Main-wheel steering lock**
The lock condition compared the right steering command to itself. It now checks that both the left and right commands are centred.

**33. Eagle-claw target angles**
The left and right target values were swapped relative to every other use of `target[1]`/`target[2]`. Corrected the mapping so left maps to left and right to right.

**34. Brake temperature divide-by-zero**
At zero airspeed the heat formula divided by `tas`, producing NaN temperatures while parked. It is now guarded.

**35. Trim-speed PID applied twice**
In the normal (non-override) pitch path the trim-speed PID output was added to the command twice. It is now applied once.

**36. Average CAS in autopilot pitch**
Four autopilot pitch paths averaged the pilot airspeed with itself. They now average pilot and copilot, as intended.

**37. Pilot heading/track handles**
In the roll logic the pilot heading and track handles were mapped to the copilot datarefs, so the average used the copilot side twice. They now point at the real pilot datarefs.

**38. Average radio altitude**
The FMS data bus averaged the pilot radio altimeter with itself. It now averages pilot and copilot.

**39. Reverser "deployed" detection**
In Lua `0` is truthy, so `get(L) or get(R)` always returned the left value and the right reverser was ignored. Each side is now compared to 1.

**40. Wing and tail airfoils**
Every lifting surface used the generic symmetric NACA 0012 (the nacelle sections used NACA 0009), so the model had no wing camber and the 777 airfoils shipped with the aircraft were never referenced. The supplied root/mid1/mid2/tip, horizontal-tail and vertical-tail airfoils are now assigned to the matching sections.

**41. Empty weight**
The aircraft data used the 777-300 empty weight (353,600 lb). It now uses the 777-300ER operating empty weight (370,000 lb).

**42. EGT limits in the wrong units**
The aircraft is configured for Celsius EGT, but the green/red limits held Fahrenheit numbers (1750/1790). They are now 954.4 °C and 976.7 °C.

**43. CDU/README unlock code removed**
The flight instruments and both CDUs used to stay dead until the hidden README page was given the code "BOEING", and on Windows a nag pop-up was spawned while locked. The unlock gate, the code-entry handler, the `mshta` pop-up, and the cockpit "READ THE README" overlay and texture are all removed. The CDU now boots straight to the normal IDENT page like a regular 777.

**44. Autothrottle flight-director interlock**
The test named `flt_dir_off` compared both flight directors to 1 (on), so the autothrottle treated the flight directors as off whenever they were on. It now requires both switches to be 0, correcting SPD-mode engagement and release.

**45. Flap movement rate**
The flap animation picked a travel time from the current detent instead of the segment being travelled, then applied frame scaling twice. Some segments crawled and full travel took almost a minute. Each segment now uses its own degrees-per-second rate; secondary and alternate modes stay at one-third speed, and full travel takes about 20 seconds.

## Added: weather radar control page

The 777 ND is X-Plane's own EFIS map instrument (`EFIS_map_s_HM ND` in `777.acf`), so X-Plane 12.3+ draws weather radar returns on it directly. The aircraft already had radar installed in PlaneMaker and a working WXR button, but nothing ever selected a radar mode, so on a cold & dark start the ND stayed blank.

The panel itself is not modelled in 3D, so the full control set lives on a new CDU page.

**Where:** `INDEX` -> `EFIS OPTIONS` -> `RADAR` (left key 6), or `EFIS OPTIONS` bottom-left `<RADAR`.

| Key | Action |
|-----|--------|
| L1 / R1 | Radar mode: OFF / TEST / WX / WX+T / MAP / TURB |
| L2 / R2 | Gain down / up (shows `CAL` in the calibrated 0.95-1.05 band) |
| L3 / R3 | Antenna tilt down / up (-15 to +15 degrees) |
| L4 / R4 | STAB / GCS toggle |
| L5 / R5 | PWS toggle / multi-scan mode (OFF/AUTO/PATH/ALL/ELEV) |
| L6 / R6 | Auto-tilt toggle / back to EFIS OPTIONS |

Left and right CDUs control the captain and first officer radars separately. Selecting any mode other than `OFF` also switches that side's ND radar display on (the title shows `ND:ON`). The EFIS **WXR** switch / EFIS OPTIONS `WXR` line still turns the display off and on by itself.

**Requires:** X-Plane 12.3 or newer. On older versions the page appears but the controls do nothing.

## Flight-model notes

The airfoil, empty-weight and EGT corrections are clear data errors. Other flight-model values
(control-surface travel and the FBW thrust normalisation) were left as authored because they
are tuning values with no single correct figure. The fuel system was verified: three tanks
(left/centre/right) with a total capacity of 320,773 lb, matching the real 777-300ER maximum
fuel load.

In-sim checks still needed:

1. The aircraft trims, rotates and cruises sensibly with the new wing and tail airfoils (watch stall speed and cruise AoA).
2. Weight & Balance reports about 370,000 lb empty and 320,770 lb of fuel at full load.
3. The EGT amber/red arcs start near 954/977 °C rather than 1750/1790.

## Known gaps left alone

These are dormant code paths or features that were never implemented, so nothing was invented:

- `calc_stab_trim` (CG-MAC entry) - no implementation exists; calls are now guarded.
- `packL` / `packR` / `trimL` / `trimR` and `wai` / `eai_l` / `eai_r` - dead handlers that are never called.
- `acarsSystem` and `posreport.lua` - dormant; their `dofile`s are commented out.
- The FMC route/LEGS, VNAV, LNAV, PROGRESS, FIX, HOLD and ATC pages - upstream features that were never implemented. Those keys deliberately show KEY/FUNCTION INOP; this is not a one-line defect.
- The center-CDU `idNum` ternary is unchanged: the backing arrays only contain L/R entries, so returning a third index would crash.
