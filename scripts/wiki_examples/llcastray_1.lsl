// Second Life wiki example 1 of 4 on the page llCastRay, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llcastray/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlCastRay
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llcastray.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    touch_start(integer total_number)
    {
        vector start = llGetPos();
        vector end = start + <10,0,0> * llGetRot();

        list data = llCastRay(start, end, []);
        llOwnerSay(llList2CSV(data));
    }
}
