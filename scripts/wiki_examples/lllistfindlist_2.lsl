// Second Life wiki example 2 of 3 on the page llListFindList, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllistfindlist/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlListFindList
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllistfindlist.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

list avatarsWhoFoundMagicLeaves = ["Fire Centaur","Red Leaf"];
default
{
    state_entry()
    {
        integer index = llListFindList(avatarsWhoFoundMagicLeaves, ["Fire Centaur","Red Leaf"]);
        if (index != -1)
        {
            list output = llList2List(avatarsWhoFoundMagicLeaves, index, index + 1);
            llOwnerSay(llDumpList2String(output, ","));
            // Object: Fire Centaur, Red Leaf
        }
    }
}
