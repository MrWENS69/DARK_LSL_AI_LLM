// Second Life wiki example 4 of 4 on the page llAllowInventoryDrop, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llallowinventorydrop/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlAllowInventoryDrop
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llallowinventorydrop.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

integer allow;

default
{
    touch_start(integer num)
    {
        llAllowInventoryDrop(allow = !allow);
        llOwnerSay("llAllowInventoryDrop == " + llList2String(["FALSE","TRUE"], allow));
    }

    changed(integer change)
    {
        //note that it's & and not &&... it's bitwise!
        if (change & CHANGED_ALLOWED_DROP)
            llOwnerSay("The inventory has changed as a result of a user without mod permissions dropping
                        an item on the prim and it being allowed by the script.");
    }
}
