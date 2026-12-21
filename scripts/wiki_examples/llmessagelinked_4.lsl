// Second Life wiki example 4 of 4 on the page llMessageLinked, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llmessagelinked/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlMessageLinked
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llmessagelinked.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    // To propagate an unlimited number of arguments of any type.
    // Presumed, the separator string isn't used in any source string!
    state_entry()
    {
        list my_list = [1, 2.0, "a string", <1, 2, 3>, <1, 2, 3, 4>, llGetOwner()];
        string list_parameter = llDumpList2String(my_list, "|");    // Convert the list to a string
        llMessageLinked(LINK_THIS, 0, list_parameter, "");
    }

    link_message(integer sender_num, integer num, string list_argument, key id)
    {
        list re_list = llParseString2List(list_argument, ["|"], []);    // Parse the string back to a list
    }
}
