// Second Life wiki example 1 of 2 on the page llAcos, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llacos/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlAcos
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llacos.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

//  This example exercises the full valid range of argument from -1.0 to +1.0

default
{
    touch_start(integer num_detected)
    {
        float random = llFrand(2.0) - 1.0;

        llOwnerSay("The arccosine of " + (string)random + " is " + (string)llAcos(random));
    }
}
