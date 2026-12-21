// Second Life wiki example 1 of 1 on the page llAsin, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llasin/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlAsin
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llasin.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Touch the object with this script in it to see the arcsine of random numbers!
default
{
    touch_start(integer num)
    {
        float r = llFrand(2) - 1.0;
        llOwnerSay("The arcsine of " + (string)r + " is " + (string)llAsin(r));
    }
}
