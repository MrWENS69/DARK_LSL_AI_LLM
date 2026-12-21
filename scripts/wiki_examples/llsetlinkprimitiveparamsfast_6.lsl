// Second Life wiki example 6 of 9 on the page llSetLinkPrimitiveParamsFast, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetlinkprimitiveparamsfast/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetLinkPrimitiveParamsFast
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetlinkprimitiveparamsfast.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    state_entry() {
        vector scale = llGetScale();
        float X = scale.x;
        float Y = scale.y;

        llSetPrimitiveParams([
            PRIM_SIZE, <X, Y, 0.1>, // keep the prim thin
            PRIM_TYPE, PRIM_TYPE_BOX, 0, <0.0, 1.0, 0.0>, 0.0, ZERO_VECTOR,
                <1.0 - (0.4 / X), 1.0 - (0.4 / Y), 0.0>, ZERO_VECTOR
        ]);
        // We used the equation "answer = 1 - desired_taper"
    }

    changed(integer change) {
        if(change & CHANGED_SCALE) {
            llResetScript();
        }
    }
}
