// Second Life wiki example 1 of 3 on the page llRot2Euler, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llrot2euler/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlRot2Euler
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llrot2euler.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        rotation input = llGetRot();
        llSay(0, "The Rot2Euler of " + (string)input + " is: " + (string) llRot2Euler(input) );
    }
}
