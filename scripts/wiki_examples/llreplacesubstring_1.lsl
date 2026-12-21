// Second Life wiki example 1 of 3 on the page llReplaceSubString, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llreplacesubstring/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlReplaceSubString
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llreplacesubstring.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        string ex = "red foxes, red hens, red turnips";
        // Replace first 2 matches, starting from the left side
        ex = llReplaceSubString(ex, "red", "blue", 2);
        llSay(0, ex); // Should say "blue foxes, blue hens, red turnips"
    }
}
