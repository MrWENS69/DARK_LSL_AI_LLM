// Second Life wiki example 1 of 2 on the page llGetPos, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetpos/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetPos
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetpos.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    touch_start(integer total_number)
    {
        // When touched, check the position of
        // the object, save it to "position",
        // then convert it into a string and
        // say it.
        vector position = llGetPos();
        llSay(0, (string)position);
    }
}
