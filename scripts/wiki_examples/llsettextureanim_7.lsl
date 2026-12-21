// Second Life wiki example 7 of 7 on the page llSetTextureAnim, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsettextureanim/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetTextureAnim
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsettextureanim.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

integer textureIsBeingAnimated;

default {
    touch_start(integer num_detected) {
        if (textureIsBeingAnimated)
            llSetTextureAnim(ANIM_ON | LOOP, ALL_SIDES, 1, 5, 0.0, 0.0, 1.0);
        else
            llSetTextureAnim(ANIM_ON | SMOOTH, ALL_SIDES, 1, 5, 5.0, 1.0, 1.0);

        // toggle back and forth between TRUE (1) and FALSE (0)
        textureIsBeingAnimated = !textureIsBeingAnimated;
    }
}
