// Second Life wiki example 1 of 1 on the page llCreateCharacter, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llcreatecharacter/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlCreateCharacter
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llcreatecharacter.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

create_character()
{
    // Clear any previous character behaviors
    llDeleteCharacter();

    // MAX_SPEED is @ 20 by default
    llCreateCharacter([ CHARACTER_MAX_SPEED, 25,
                        CHARACTER_DESIRED_SPEED, 15.0]);
}

patrol_around(vector targetPos)
{
    list points = [targetPos + <5, 0, 0>, targetPos - <5, 0, 0>];
    llPatrolPoints(points, []);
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
        patrol_around(llGetPos());
    }
}
