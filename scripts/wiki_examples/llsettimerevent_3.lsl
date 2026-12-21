// Second Life wiki example 3 of 4 on the page llSetTimerEvent, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsettimerevent/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetTimerEvent
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsettimerevent.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// The timer event will never fire.
default
{
    state_entry()
    {
        llSetTimerEvent(5.0);
        // Sensor every 2.5 seconds
        llSensorRepeat("", NULL_KEY, FALSE, 0.0, 0.0, 2.5);
    }

    no_sensor()
    {
        llSetTimerEvent(5.0);
    }

    timer()
    {
        llSay(0, "I will never happen.");
        llSay(0, "Well, unless llSensorRepeat() magically finds something,"+
                    "or maybe there's 2.5+ seconds of lag and the timer()"+
                    "event queues.");
    }
}
