// Second Life wiki example 2 of 4 on the page llSetRot, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetrot/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetRot
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetrot.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

rotation rot_xyzq;

default
{
    state_entry()
    {
        vector xyz_angles = <0,1.0,0>; // This is to define a 1 degree change
        vector angles_in_radians = xyz_angles*DEG_TO_RAD; // Change to Radians
        rot_xyzq = llEuler2Rot(angles_in_radians); // Change to a Rotation
    }

    touch_start(integer s)
    {
        llSetRot(llGetRot()*rot_xyzq/llGetRootRotation()/llGetRootRotation()); //Do the Rotation...
    }
}
