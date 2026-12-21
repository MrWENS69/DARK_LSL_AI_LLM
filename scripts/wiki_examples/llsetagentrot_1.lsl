// Second Life wiki example 1 of 1 on the page llSetAgentRot, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetagentrot/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetAgentRot
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetagentrot.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Turn the touching avatar to face the same direction as the prim.

default
{
    state_entry()
    {
        llSetText("Avatar Rotator", llGetColor(ALL_SIDES), 1.0);
    }

    touch_start(integer total_number)
    {
        llRequestPermissions(llDetectedKey(0), PERMISSION_TRIGGER_ANIMATION);
    }

    run_time_permissions(integer perm)
    {
        if (perm & PERMISSION_TRIGGER_ANIMATION)
        {
            llSetAgentRot(llGetRot(), 0);
        }
    }
}
