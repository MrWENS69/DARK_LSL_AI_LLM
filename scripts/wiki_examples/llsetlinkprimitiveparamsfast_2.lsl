// Second Life wiki example 2 of 9 on the page llSetLinkPrimitiveParamsFast, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetlinkprimitiveparamsfast/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetLinkPrimitiveParamsFast
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetlinkprimitiveparamsfast.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    touch_start(integer total_number) {
        integer numberOfPrims = llGetNumberOfPrims();

        if (numberOfPrims < 2) return;

        vector link_pos;
        list params;

        integer link = 2; // start with first child prim
        do {
            // get a child prim's local position (relative to the root prim)
            link_pos = llList2Vector(
                llGetLinkPrimitiveParams(link, [PRIM_POS_LOCAL]), 0);

            link_pos.z += 0.25; // relative to root's local z-axis

            params += [PRIM_LINK_TARGET, link,
                       PRIM_POS_LOCAL, link_pos];
        } while (++link <= numberOfPrims);

        if (!llGetListLength(params)) return;

        // the params list starts with PRIM_LINK_TARGET
        llSetLinkPrimitiveParamsFast(2, params);
    }
}
