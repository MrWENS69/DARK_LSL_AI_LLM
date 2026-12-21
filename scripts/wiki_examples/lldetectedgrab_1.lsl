// Second Life wiki example 1 of 2 on the page llDetectedGrab, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lldetectedgrab/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlDetectedGrab
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lldetectedgrab.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        llSetStatus(PRIM_PHYSICS, TRUE); // This allows the object to be "grabbed" and dragged
    }
    touch(integer num_detected)
    {
        llSay(0, (string)llDetectedGrab(0)); // Be prepared for a great amount of chatted info.
                                              // The faster you move the mouse while grabbing the object the greater the offset becomes.
                                              // This is not due to the speed but the reaction time of the turn around of the physical prim,
                                              // thus an offset (distance from grab to prim center) is created and measured by this function.
    }
}
