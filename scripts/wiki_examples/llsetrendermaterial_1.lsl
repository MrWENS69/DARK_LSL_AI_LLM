// Second Life wiki example 1 of 1 on the page llSetRenderMaterial, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetrendermaterial/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetRenderMaterial
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetrendermaterial.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        // the first material alphabetically inside the same prim's inventory
        string material = llGetInventoryName(INVENTORY_MATERIAL, 0);

        // set it on all sides of the prim containing the script
        llSetRenderMaterial(material, ALL_SIDES);
    }
}
