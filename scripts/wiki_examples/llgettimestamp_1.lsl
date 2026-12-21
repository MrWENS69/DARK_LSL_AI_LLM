// Second Life wiki example 1 of 2 on the page llGetTimestamp, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgettimestamp/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetTimestamp
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgettimestamp.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Reset tracker

string BOOT_TIME;

default
{
    state_entry()
    {
        BOOT_TIME = llGetTimestamp(); // state_entry is triggered on script reset.
    }

    touch_start(integer num)
    {
        llSay(PUBLIC_CHANNEL, "The last script was last reset @ " + BOOT_TIME);
        llSay(PUBLIC_CHANNEL, "Right now it is " + llGetTimestamp());
    }
}
