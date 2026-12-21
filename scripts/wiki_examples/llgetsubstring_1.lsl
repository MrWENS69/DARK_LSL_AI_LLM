// Second Life wiki example 1 of 2 on the page llGetSubString, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetsubstring/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetSubString
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetsubstring.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        string word = "Hello!";
        llOwnerSay(llGetSubString(word, 0, 0));
        // Object: H
        llOwnerSay(llGetSubString(word, -1, -1));
        // Object: !
        llOwnerSay(llGetSubString(word, 2, 3));
        // Object: ll
    }
}
