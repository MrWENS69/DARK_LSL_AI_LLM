// Second Life wiki example 1 of 2 on the page llCSV2List, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llcsv2list/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlCSV2List
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llcsv2list.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        string csv = "first,second,third";
        list my_list = llCSV2List(csv);
        llOwnerSay("CSV: " + csv);
        integer i;
        integer num_list = llGetListLength(my_list);
        for (i = 0; i < num_list; ++i)
        {
            llOwnerSay("my_list[" + (string)i + "]: " + llList2String(my_list, i));
        }
    }
}
