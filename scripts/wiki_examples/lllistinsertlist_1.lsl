// Second Life wiki example 1 of 2 on the page llListInsertList, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllistinsertlist/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlListInsertList
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllistinsertlist.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

list numbers = [3, "three", 2, "two", 1, "one"];
default
{
    state_entry()
    {
        llOwnerSay(llDumpList2String(numbers, ","));
        // Object: 3,three,2,two,1,one
        integer index = llListFindList(numbers, [2]);
        if (index != -1)
        {
            numbers = llListInsertList(numbers, [2.5, "two and a half"], index);
            llOwnerSay(llDumpList2String(numbers, ","));
            // Object: 3,three,2.500000,two and a half,2,two,1,one
        }
    }
}
