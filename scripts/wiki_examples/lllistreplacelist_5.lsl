// Second Life wiki example 5 of 7 on the page llListReplaceList, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllistreplacelist/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlListReplaceList
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllistreplacelist.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    state_entry() {
        list MyOldList = ["a", "b", "e", "d"];
        list MyNewList = llListReplaceList(MyOldList, ["c"], 2, 2);  // Replace the range starting and ending at index 2 with ["c"]

        llOwnerSay("\"" + llList2CSV(MyOldList) + "\"  ->  \"" + llList2CSV(MyNewList) + "\"");
        // Will say: "a, b, e, d"  ->  "a, b, c, d"
    }
}
