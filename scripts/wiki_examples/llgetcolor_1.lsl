// Second Life wiki example 1 of 1 on the page llGetColor, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetcolor/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetColor
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetcolor.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Tells the owner the color on all sides
default
{
    state_entry()
    {
        integer i = 0;
        integer max = llGetNumberOfSides();
        while(i < max)
        {
            llOwnerSay("Face " + (string) i + " color is " + (string) llGetColor(i));
            ++i;
        }
    }
}
