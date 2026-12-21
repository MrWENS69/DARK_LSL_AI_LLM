// Second Life wiki example 1 of 1 on the page llTan, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lltan/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlTan
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lltan.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Touch the object with this script in it to see the tangent of random numbers!
default
{
    touch_start(integer num)
    {
        float r = llFrand(TWO_PI);
        llOwnerSay("The tangent of " + (string)r + " in radians or " + (string)(r * RAD_TO_DEG) + " in degrees is " + (string)llTan(r));
    }
}
