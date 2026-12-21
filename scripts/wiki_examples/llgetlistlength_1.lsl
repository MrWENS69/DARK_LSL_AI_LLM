// Second Life wiki example 1 of 4 on the page llGetListLength, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetlistlength/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetListLength
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetlistlength.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

//Basic usage
default
{
    state_entry()
    {
        list testList = ["one", "two", "three"];
        integer length = llGetListLength(testList);
        llOwnerSay("There are " + (string)length + " entries in the list.");
    }
}
