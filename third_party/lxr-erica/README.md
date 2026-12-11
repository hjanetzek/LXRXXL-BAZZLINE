# The LXR's oscillator tables, from Erica Synths' GPL-3.0 LXR firmware

`wavetable.c` / `wavetable.h` (the band-limited square, saw and triangle tables, one per octave, and the
sine table; created 2012 by Julian Schmidt for the Sonic Potions LXR) are vendored unmodified from Erica
Synths' [lxr-desktop-app](https://github.com/erica-synths/lxr-desktop-app) at the commit in
`VENDORED_COMMIT`, at their upstream paths (`Core/Src/...`, `Core/Inc/...`).

- **Licence:** GPL-3.0-only, © 2012-2026 Erica Synths, with the additional permission and terms in
  `NOTICE.md` (GPL-3.0 section 7); `LICENSE` is the GPL-3.0 text. This covers these two files only;
  LXRXXL BAZZLINE's own code keeps its licence (the repository's `LICENSE`).
- **Trademarks:** per `NOTICE.md`, "Erica Synths", "LXR" and "LXR-02" are Erica Synths' names. They
  appear in LXRXXL BAZZLINE only in truthful compatibility or origin statements; LXRXXL BAZZLINE is not
  made, approved or endorsed by Erica Synths.
- **Same tables as before:** they replace the LXR02Open copy (`third_party/lxr02open/`), which was the
  only LXR02Open code the plugin compiled. The compiled table data is byte-identical (the `.rodata` of
  the object, 75,792 bytes, compares equal) and the engine test's renders hash the same.
- **Shims (ours, not Erica's):** `shim/stm32f7xx_hal.h` (wavetable.h includes the STM32 HAL only for
  `<stdint.h>`) and `shim/Soundengine/config.h` (wavetable.c includes the firmware's config only for
  `INDTCM`, the STM32F7 DTCM placement: empty here).
