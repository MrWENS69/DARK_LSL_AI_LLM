// Second Life wiki example 3 of 5 on the page llListFindStrided, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllistfindstrided/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlListFindStrided
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllistfindstrided.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

list numbers = [1, 2, 3, 4, 5];

default {
    state_entry() {
        integer index = llListFindStrided(numbers, [3], 0, -1, 1);
        if (index != -1) {
            list three_four = llList2List(numbers, index, index + 1);
            llOwnerSay(llDumpList2String(three_four, ","));
            // Output: 3,4
        }
    }
}
