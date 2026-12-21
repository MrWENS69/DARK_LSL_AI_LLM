// Second Life wiki example 3 of 3 on the page llRot2Fwd, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llrot2fwd/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlRot2Fwd
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llrot2fwd.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    touch_start(integer total_number)
    {
        vector v = llRot2Fwd( llGetLocalRot() );
        llSetPos( llGetLocalPos() + v * 5 );
    }
}
