// Second Life wiki example 4 of 5 on the page llListFindStrided, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllistfindstrided/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlListFindStrided
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllistfindstrided.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Search for two items at once to find a pattern in a list
list avatarsWhoFoundMagicLeaves = ["Water Duck", "Green Ham", "Fire Centaur", "Red Leaf"];

default {
    state_entry() {
        integer index = llListFindStrided(avatarsWhoFoundMagicLeaves, ["Fire Centaur", "Red Leaf"], 0, -1, 2);
        if (index != -1) {
            list output = llList2List(avatarsWhoFoundMagicLeaves, index, index + 1);
            llOwnerSay(llDumpList2String(output, ","));
            // Output: Fire Centaur,Red Leaf
        }
    }
}
