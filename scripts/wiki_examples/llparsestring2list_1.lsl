// Second Life wiki example 1 of 3 on the page llParseString2List, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llparsestring2list/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlParseString2List
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llparsestring2list.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        // Using separators (discarded) and spacers (kept)
        string my_string = "A crazy fox.  Saw the moon..";
        list my_list = llParseString2List(my_string, [" "], ["."]);
        llOwnerSay("<" + llDumpList2String(my_list, "><") + ">");
        // Output: <A><crazy><fox><.><Saw><the><moon><.><.>

        // Compare with llParseStringKeepNulls to keep empty strings
        my_list = llParseStringKeepNulls(my_string, [" "], ["."]);
        llOwnerSay("<" + llDumpList2String(my_list, "><") + ">");
        // Output: <A><crazy><fox><.><><><Saw><the><moon><.><><.><>
    }
}
