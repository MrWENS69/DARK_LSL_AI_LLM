// Second Life wiki example 1 of 2 on the page llFleeFrom, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llfleefrom/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlFleeFrom
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llfleefrom.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

vector last_touched_pos;
key last_touched_key;

default
{
    state_entry()
    {
        llCreateCharacter([CHARACTER_DESIRED_SPEED, 50.0]);
    }

    touch_start(integer total_number)
    {
        last_touched_key = llDetectedKey(0);
        last_touched_pos = llDetectedPos(0);
        llFleeFrom(last_touched_pos, 10, []);
        llSetTimerEvent(0.2);
    }

    timer()
    {
        vector last_touched_pos_now = llList2Vector(llGetObjectDetails(last_touched_key, [OBJECT_POS]), 0);
        if ( llVecDist(last_touched_pos, last_touched_pos_now) > 1 )
        {
            last_touched_pos = last_touched_pos_now;
            llFleeFrom(last_touched_pos, 10, []);
        }
    }
}
