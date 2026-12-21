// Second Life wiki example 1 of 1 on the page llResetTime, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llresettime/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlResetTime
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llresettime.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    state_entry()
    {
        llResetTime();
    }
    touch_start(integer num_touch)
    {
        float time = llGetTime(); //Instead getting, and then resetting the time, we could use llGetAndReset() to accomplish the same thing.
        llResetTime();
        llSay(0,(string)time + " seconds have elapsed since the last touch." );
    }
}
