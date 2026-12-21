// Second Life wiki example 2 of 2 on the page llGetPos, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetpos/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetPos
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetpos.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    on_rez(integer param)
    {
        // Adding .x .y or .z after the vector name can be used to get the float value of just that axis.
        vector pos = llGetPos();
        float Z = pos.z; // <--- Like this.
        if(Z > 500.0)
        llOwnerSay("Oooh! I'm up high!");
    }
}
