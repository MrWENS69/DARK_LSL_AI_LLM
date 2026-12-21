// Second Life wiki example 1 of 1 on the page llVolumeDetect, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llvolumedetect/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlVolumeDetect
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llvolumedetect.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        llVolumeDetect(TRUE); // Starts llVolumeDetect
    }
    collision_start(integer total_number)
    {
        llSay(0, "Detected!"); // Tells you when something penetrates the prim
    }
}
