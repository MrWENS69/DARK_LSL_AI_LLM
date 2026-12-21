// Second Life wiki example 1 of 1 on the page llDetectedGroup, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lldetectedgroup/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlDetectedGroup
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lldetectedgroup.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

//Gives inventory only to agents with the same active group
default
{
    touch_start(integer total_number)
    {
        if (llDetectedGroup(0) )     //same as llSameGroup(llDetectedKey(0) ) (with llSameGroup, detected must be in the sim)
            llGiveInventory(llDetectedKey(0), llGetInventoryName(INVENTORY_OBJECT, 0) );
        else
            llSay(0, "Wrong active group!");
    }
}
