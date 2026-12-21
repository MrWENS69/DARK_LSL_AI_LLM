// Second Life wiki example 1 of 2 on the page llSetLocalRot, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetlocalrot/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetLocalRot
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetlocalrot.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

rotation rot_xyzs;

default
{
    state_entry()
    {
        vector xyz_angles = <0,1.0,0>; // This defines a 1 degree change on the Y axis
        vector angles_in_radians = xyz_angles*DEG_TO_RAD; // Change to radians
        rot_xyzs = llEuler2Rot(angles_in_radians); // Convert to a rotation
    }

    touch_start(integer s)
    {
        llSetLocalRot(llGetLocalRot()*rot_xyzs); // Apply the increment rotation to the prim's current rotation
    }
}
