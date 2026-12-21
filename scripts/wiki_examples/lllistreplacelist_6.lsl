// Second Life wiki example 6 of 7 on the page llListReplaceList, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllistreplacelist/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlListReplaceList
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllistreplacelist.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    state_entry() {
        list MyList = ["a", "b", "x", "y"];
        MyList = llListReplaceList(MyList, ["c", "d"], 2, 3);  // Replace entries 2 & 3 with new values

        llOwnerSay("\"" + llList2CSV(MyList) + "\"");  // Display the modified list
        // Will say: "a, b, c, d"
    }
}
