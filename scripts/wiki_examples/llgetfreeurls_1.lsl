// Second Life wiki example 1 of 2 on the page llGetFreeURLs, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetfreeurls/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetFreeURLs
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetfreeurls.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    touch_start(integer num_detected)
    {
        integer numberOfFreeURLs = llGetFreeURLs();

        if (numberOfFreeURLs)
        {
            llSay(0, "There are " + (string)numberOfFreeURLs + " available HTTP-In URLs left in this region.");
        }
        else
        {
            llSay(0, "WARNING: There are no HTTP-In URLs available anymore.");
        }
    }
}
