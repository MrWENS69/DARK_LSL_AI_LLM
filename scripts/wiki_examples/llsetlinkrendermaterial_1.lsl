// Second Life wiki example 1 of 1 on the page llSetLinkRenderMaterial, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetlinkrendermaterial/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetLinkRenderMaterial
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetlinkrendermaterial.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    touch_start(integer detected)
    {
        llSetLinkRenderMaterial(LINK_SET, my_material, ALL_SIDES);
    }
}
