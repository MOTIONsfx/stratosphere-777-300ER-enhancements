# stratosphere-777-FIXES-AND-IMPROVEMENTS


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
