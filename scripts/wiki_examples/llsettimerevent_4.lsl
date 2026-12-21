// Second Life wiki example 4 of 4 on the page llSetTimerEvent, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsettimerevent/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetTimerEvent
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsettimerevent.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Using a timer to simulate multiple timers
integer counter_a = 0;
integer counter_b = 0;

default
{
    state_entry()
    {
        //Starting Timer Event
        llSetTimerEvent(1.0);
    }

    timer()
    {
        //Increment counters
        counter_a++;
        counter_b++;

        if(counter_a >= 100)
        {
            //Resetting Counter A
            counter_a = 0;
            llOwnerSay("Counter a has reached 100");
        }

        if(counter_b >= 200)
        {
            //Resetting counter B
            counter_b = 0;
            llOwnerSay("Counter b has reached 200");
        }

    }
}
