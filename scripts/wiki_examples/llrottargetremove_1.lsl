// Second Life wiki example 1 of 1 on the page llRotTargetRemove, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llrottargetremove/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlRotTargetRemove
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llrottargetremove.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

vector standrot = <0.0, 0.0, 0.0>;
vector fliprot = <45.0, 0.0, 0.0>;

// Simple two-state rotation target detection and rotation
// Detects when an object reaches a target rotation and applies changes

integer rottarget;

default
{
    state_entry()
    {
        rottarget = llRotTarget(llEuler2Rot(fliprot * DEG_TO_RAD), 0.1);
        llSetPrimitiveParams([PRIM_ROTATION, llEuler2Rot(standrot * DEG_TO_RAD)]);
    }

    not_at_rot_target()
    {
        llRotTargetRemove(rottarget);
        llOwnerSay("not there");
    }

    touch_start(integer total_number)
    {
        state rotatestate;
    }
}

state rotatestate
{
    state_entry()
    {
        rottarget = llRotTarget(llEuler2Rot(fliprot * DEG_TO_RAD), 0.1);
        llSetPrimitiveParams([PRIM_ROTATION, llEuler2Rot(fliprot * DEG_TO_RAD)]);
    }

    at_rot_target(integer tnum, rotation targetrot, rotation ourrot)
    {
        llRotTargetRemove(rottarget);
        llOwnerSay("there");
    }

    touch_start(integer touched)
    {
        state default;
    }
}
