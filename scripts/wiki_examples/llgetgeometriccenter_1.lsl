// Second Life wiki example 1 of 2 on the page llGetGeometricCenter, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetgeometriccenter/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetGeometricCenter
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetgeometriccenter.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    touch_start(integer total_number)
    {
        llOwnerSay("Geometric center of the object relative to the root prim: " + (string)llGetGeometricCenter());
    }
}
