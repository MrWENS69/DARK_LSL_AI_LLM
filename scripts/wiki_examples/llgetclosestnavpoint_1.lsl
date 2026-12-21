// Second Life wiki example 1 of 1 on the page llGetClosestNavPoint, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetclosestnavpoint/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetClosestNavPoint
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetclosestnavpoint.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

create_character()
{
    // Clear any previous character behaviors
    llDeleteCharacter();

    // default speed is 20
    llCreateCharacter([CHARACTER_DESIRED_SPEED, 10.0]);
    llWanderWithin(llGetPos(), <64.0, 64.0, 2.0>, []);
}

default
{
    on_rez(integer start_param)
    {
        llResetScript();
    }

    state_entry()
    {
        create_character();
    }

    touch_start(integer num_detected)
    {
        vector currentPos = llGetPos();
        list points = llGetClosestNavPoint(currentPos, [GCNP_RADIUS, 10.0] );

        if (!llGetListLength(points))
            return;

        llSay(0, "current position " + (string)currentPos
            + " and closest nav point " + (string)llList2Vector(points, 0) );
    }
}
