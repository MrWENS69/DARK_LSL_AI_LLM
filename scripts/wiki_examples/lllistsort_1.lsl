// Second Life wiki example 1 of 7 on the page llListSort, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllistsort/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlListSort
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllistsort.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

list numbers = [3, "three", 2, "two", 1, "one"];
default
{
    state_entry()
    {
        llOwnerSay(llDumpList2String(numbers, ","));
        // Object: 3,three,2,two,1,one
        numbers = llListSort(numbers, 2, TRUE);
        llOwnerSay(llDumpList2String(numbers, ","));
        // Object: 1,one,2,two,3,three
    }
}
