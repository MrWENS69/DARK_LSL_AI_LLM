// Second Life wiki example 2 of 2 on the page llDetectedTouchUV, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lldetectedtouchuv/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlDetectedTouchUV
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lldetectedtouchuv.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

integer numberOfRows    = 12;
integer numberOfColumns = 12;

default
{
    touch_start(integer num_detected)
    {
        vector touchUV = llDetectedTouchUV(0);

        integer columnIndex = (integer) (touchUV.x * numberOfColumns);
        integer rowIndex    = (integer) (touchUV.y * numberOfRows);
        integer cellIndex   = rowIndex * numberOfColumns + columnIndex;

        llSay(PUBLIC_CHANNEL, "UV grid (" + (string)columnIndex + ", " + (string)rowIndex + ") --> cell " + (string)cellIndex);
    }
}
