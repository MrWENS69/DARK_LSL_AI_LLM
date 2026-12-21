// Second Life wiki example 1 of 1 on the page llRotTarget, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llrottarget/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlRotTarget
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llrottarget.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

vector standrot = <0.0, 0.0, 0.0>;
vector fliprot = <45.0, 0.0, 0.0>;

// simple two-state rot target detection and rotation by Hypatia Callisto
// works to detect a rotation target. An example demonstrating
// at_rot_target, not_at_rot_target, llRotTarget, and llRotTargetRemove

integer rottarget;

default
{
    state_entry(){
        rottarget = llRotTarget(llEuler2Rot(fliprot*DEG_TO_RAD), 0.1);
        llSetPrimitiveParams ([PRIM_ROTATION, llEuler2Rot(standrot*DEG_TO_RAD)]); // rotate to starting point
    }

    not_at_rot_target()
    {
        llRotTargetRemove( rottarget );
        llOwnerSay("not there"); //not at target
    }

    touch_start (integer total_number)
    {
        state rotatestate; // change to state for new position
    }
}

state rotatestate
{
    state_entry(){
        rottarget = llRotTarget(llEuler2Rot(fliprot*DEG_TO_RAD), 0.1);
        llSetPrimitiveParams ([PRIM_ROTATION, llEuler2Rot(fliprot*DEG_TO_RAD)]); // rotate to new point
    }

    at_rot_target(integer tnum, rotation targetrot, rotation ourrot)
    {
        llRotTargetRemove( rottarget );
        llOwnerSay("there"); //reached the target
    }

    touch_start(integer touched){
        state default;
    }
}
