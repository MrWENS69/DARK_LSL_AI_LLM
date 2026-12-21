// Second Life wiki example 2 of 3 on the page llSameGroup, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsamegroup/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSameGroup
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsamegroup.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    touch_start(integer total_number)
    {
        key id = llDetectedKey(0);

        if (llSameGroup(id))
        {
            integer numberOfObjectsInPrim = llGetInventoryNumber(INVENTORY_OBJECT);

            if (numberOfObjectsInPrim)
                llGiveInventory(id, llGetInventoryName(INVENTORY_OBJECT, 0));
        }
        else
        {
            llRegionSayTo(id, 0, "Wrong active group!");
        }
    }
}
