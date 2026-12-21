// Second Life wiki example 6 of 8 on the page llEmail, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llemail/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlEmail
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llemail.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        llSetTimerEvent(15.0);
    }

    timer()
    {
        llGetNextEmail("", "");
    }

    email(string time, string address, string version, string message, integer num_left)
    {
        if ((integer)version < 2)
        {
            list info = llCSV2List(llDeleteSubString(message, 0, llSubStringIndex(message, "\n\n") + 1));
            llGiveInventory(llList2Key(info, 0), llList2String(info, 1));
        }

        if (num_left)
            llGetNextEmail("","");
    }
}
