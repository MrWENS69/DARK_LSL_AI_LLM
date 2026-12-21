// Second Life wiki example 1 of 3 on the page llGetLocalPos, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetlocalpos/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetLocalPos
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetlocalpos.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    touch_start(integer vIntTouched)
    {
        string vStrMessage = "The touched prim is ";
        if (llDetectedLinkNumber(0) > 1)
        {
            vStrMessage += (string)llVecMag(llGetLocalPos()) + "m from ";
        }
        llSay(0, vStrMessage + "the root prim");
    }
}
