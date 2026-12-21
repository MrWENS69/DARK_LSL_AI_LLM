// Second Life wiki example 1 of 4 on the page llSetTimerEvent, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsettimerevent/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetTimerEvent
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsettimerevent.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// default of counter is 0 upon script load
integer counter;
float   gap = 2.0;

default
{
    state_entry()
    {
        llSetTimerEvent(gap);
    }

    touch_start(integer total_number)
    {
        llSay(0, "The timer stops.");
        llSetTimerEvent(0.0);
        counter = 0;
    }

    timer()
    {
        ++counter;
        llSay(0,
            (string)counter+" ticks have passed in " + (string)llGetTime()
            + " script seconds.\nEstimated elapsed time: " + (string)(counter * gap));
    }
}
