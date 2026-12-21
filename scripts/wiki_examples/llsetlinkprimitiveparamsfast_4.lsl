// Second Life wiki example 4 of 9 on the page llSetLinkPrimitiveParamsFast, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetlinkprimitiveparamsfast/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetLinkPrimitiveParamsFast
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetlinkprimitiveparamsfast.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    touch_start(integer num_detected) {
        llSetLinkPrimitiveParamsFast(LINK_ROOT, [
            PRIM_COLOR, ALL_SIDES, <1.0, 0.0, 0.0>, 1.0
        ]);
        llSetLinkPrimitiveParamsFast(2, [
            PRIM_COLOR, ALL_SIDES, <0.0, 1.0, 0.0>, 1.0
        ]);
    }
}
