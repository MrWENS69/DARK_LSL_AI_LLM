// Second Life wiki example 1 of 8 on the page llSubStringIndex, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsubstringindex/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSubStringIndex
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsubstringindex.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    touch_start(integer num_detected)
    {
        string  name       = llDetectedName(0);
        integer spaceIndex = llSubStringIndex(name, " ");

        // no conditional check is needed for (spaceIndex == -1)
        // because we KNOW the legacy name must have a space

        // extract the substring from the first character to the one before the space
        string  firstName  = llGetSubString(name, 0, spaceIndex - 1);

        llSay(PUBLIC_CHANNEL, firstName + " touched me.");
    }
}
