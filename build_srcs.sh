# The source lists, shared by build.sh and test/run_tests.sh.
L=third_party/lxr-erica
# the LXR's band-limited oscillator tables (const data only): Erica Synths' GPL-3.0 release of the LXR firmware
LXR_SRCS="$L/Core/Src/Soundengine/DSPAudio/wavetable.c"
# the plugin
PLUGIN_SRCS="src/voice.c src/fx.c src/seq.c src/ui.c src/bl.c src/factory.c src/store.c src/preset.c src/engine.c"
# (src/voice.c includes "wavetable.h"; the shims stand in for the STM32 HAL and the firmware's config.h)
INCS="-Isrc -I$L/shim -I$L/Core/Inc -I$L/Core/Inc/Soundengine/DSPAudio"
