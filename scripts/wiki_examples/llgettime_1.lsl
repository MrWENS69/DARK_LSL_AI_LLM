// Second Life wiki example 1 of 3 on the page llGetTime, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgettime/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetTime
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgettime.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    state_entry()
    {
        llResetTime();
    }
    touch_start(integer num_touch)
    {
        float time = llGetTime();
        llResetTime();
        llSay(0, (string)time + " seconds have elapsed since the last touch.");
    }
}
