// Second Life wiki example 1 of 2 on the page llSetLinkTexture, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetlinktexture/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetLinkTexture
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetlinktexture.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    touch_start(integer detected)
    {
        llSetLinkTexture(LINK_SET, "66bf4030-04f9-a808-43ab-b48b6aeb6456", ALL_SIDES);
    }
}
