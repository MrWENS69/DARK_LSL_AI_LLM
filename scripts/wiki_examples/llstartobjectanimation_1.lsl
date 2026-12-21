// Second Life wiki example 1 of 2 on the page llStartObjectAnimation, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llstartobjectanimation/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlStartObjectAnimation
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llstartobjectanimation.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

//This script animates the object for as long as it is touched.
default
{
    state_entry()
    {
    }

    // This assumes that an animation called "MyFancyWalk" is present in the inventory of the current object.
    touch_start(integer total_number)
    {
        llSay(0, "Starting animation");
        llStartObjectAnimation("MyFancyWalk");
    }

    touch_end(integer total_number)
    {
        llSay(0, "Stopping animation");
        llStopObjectAnimation("MyFancyWalk");
    }
}
