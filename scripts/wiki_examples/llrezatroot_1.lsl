// Second Life wiki example 1 of 3 on the page llRezAtRoot, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llrezatroot/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlRezAtRoot
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llrezatroot.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

string object = "Object"; // Object in inventory
integer start_param = 10;
rotation rot;

default
{
    state_entry()
    {
        rot = llEuler2Rot(<0, 90, 90> * DEG_TO_RAD);
    }
    touch_start(integer a)
    {
        vector vec = llGetPos() + <0.0, 0.0, 5.0>; // 5 meters above this
        vector speed = llGetVel();
        llRezAtRoot(object, vec, speed, rot, start_param);
    }
}
