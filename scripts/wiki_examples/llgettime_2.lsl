// Second Life wiki example 2 of 3 on the page llGetTime, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgettime/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetTime
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgettime.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

float gHoldTime;

default
{
    touch_start(integer total_number)
    {
        float now = llGetTime();
        if (now - gHoldTime < 0.3)
        {
            llSay(PUBLIC_CHANNEL, "Double clicked");
            // Trigger one sequence of actions
        }
        else
        {
            llSetTimerEvent(0.32);
        }
        gHoldTime = now;
    }

    timer()
    {
        llSetTimerEvent(0.0);
        if (llGetTime() - gHoldTime > 0.3)
        {
            llSay(PUBLIC_CHANNEL, "Single clicked.");
            // Trigger a different sequence of actions
        }
    }
}
