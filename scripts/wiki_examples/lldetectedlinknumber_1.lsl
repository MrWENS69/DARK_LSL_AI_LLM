// Second Life wiki example 1 of 1 on the page llDetectedLinkNumber, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lldetectedlinknumber/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlDetectedLinkNumber
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lldetectedlinknumber.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
// Drop this script into the root prim of of a build
// Touch any prim to learn its link number
    touch_start(integer num_detected)
    {
        llOwnerSay("Link number clicked: " + (string)llDetectedLinkNumber(0) );
    }
}
