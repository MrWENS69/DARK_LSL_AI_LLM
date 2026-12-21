// Second Life wiki example 1 of 1 on the page llGetUnixTime, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetunixtime/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetUnixTime
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetunixtime.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Reset tracker
integer BOOT_TIME;
default
{
    state_entry()
    {
        BOOT_TIME = llGetUnixTime();
        llSetTimerEvent(0.1);
    }

    timer()
    {
        llSetText((string)(llGetUnixTime() - BOOT_TIME) + " Seconds since boot.\n\n ", <1,0,0>, 1.0);
        llSetTimerEvent(1);
    }
}
