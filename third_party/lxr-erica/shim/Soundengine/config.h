/* LXRXXL BAZZLINE shim (not from Erica Synths): wavetable.c includes the firmware's config.h only for INDTCM, the
 * STM32F7 DTCM placement of the tables. On a host they are plain const data. */
#pragma once
#define INDTCM
