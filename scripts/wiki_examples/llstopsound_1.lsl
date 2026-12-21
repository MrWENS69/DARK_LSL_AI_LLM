// Second Life wiki example 1 of 1 on the page llStopSound, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llstopsound/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlStopSound
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llstopsound.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        llLoopSound("string soundname if in object inventory or UUID", 1.0);
    }
    touch_start(integer total_number)
    {
        llStopSound();//As if by magic the sound stops!!
    }
}
