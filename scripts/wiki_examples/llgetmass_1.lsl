// Second Life wiki example 1 of 1 on the page llGetMass, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetmass/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetMass
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetmass.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

//A way of making a constant force that returns the same speed visually whatever the object is
default
{
    touch_start()
    {
        llApplyImpulse(<0.0, 0.0, 5.0> * llGetMass(), FALSE);
        // This fires the object up at the same m/s whatever the size (or difference!)
    }
}
