// Second Life wiki example 1 of 1 on the page llWanderWithin, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llwanderwithin/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlWanderWithin
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llwanderwithin.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        llCreateCharacter([CHARACTER_MAX_SPEED, 25, CHARACTER_DESIRED_SPEED, 15.0]);
        //MAX_SPEED is @ 20 by default
    }

    touch_start(integer total_number)
    {
        llWanderWithin(llGetPos(), <10.0, 10.0, 5.0>, [WANDER_PAUSE_AT_WAYPOINTS, TRUE]);
    }
}
