// Second Life wiki example 1 of 3 on the page llGetAlpha, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetalpha/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetAlpha
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetalpha.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

//Tells the owner the alpha on all sides
default
{
    state_entry()
    {
        integer i = 0;
        integer max = llGetNumberOfSides();
        while(i < max)
        {
            llSay(0,"Face "+(string)i+" alpha is " + (string)llGetAlpha(i));
            ++i;
        }
    }
}
