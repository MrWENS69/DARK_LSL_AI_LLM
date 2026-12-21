// Second Life wiki example 1 of 2 on the page llEuler2Rot, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lleuler2rot/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlEuler2Rot
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lleuler2rot.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        vector input = <73.0, -63.0, 20.0> * DEG_TO_RAD;
        rotation rot = llEuler2Rot(input);
        llSay(0,"The Euler2Rot of "+(string)input+" is: "+(string)rot );
    }
}
