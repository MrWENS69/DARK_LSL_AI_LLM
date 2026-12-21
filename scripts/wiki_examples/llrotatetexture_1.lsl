// Second Life wiki example 1 of 1 on the page llRotateTexture, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llrotatetexture/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlRotateTexture
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llrotatetexture.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    touch_start(integer total_number) {
        // Makes the object's texture rotate a quarter of turn
        llRotateTexture(PI_BY_TWO, ALL_SIDES);
    }
}
