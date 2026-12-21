// Second Life wiki example 1 of 1 on the page llSetForce, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetforce/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetForce
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetforce.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// A simple rocket script. Launches object up when touched.
// Sit on it for an interesting ride!
default {
    touch_start(integer i) {
        llSetStatus(STATUS_PHYSICS, TRUE);
        llSetForce(<0, 0, 0x7FFFFFFF>, 0);  // FLY!
    }
}
