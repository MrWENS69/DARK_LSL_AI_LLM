// Second Life wiki example 1 of 3 on the page llListFindList, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllistfindlist/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlListFindList
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllistfindlist.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

list numbers = [1, 2, 3, 4, 5];
default
{
    state_entry()
    {
        integer index = llListFindList(numbers, [3]);
        if (index != -1)
        {
            list three_four = llList2List(numbers, index, index + 1);
            llOwnerSay(llDumpList2String(three_four, ","));
            // Object: 3,4
        }
    }
}
