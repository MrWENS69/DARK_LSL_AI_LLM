// Second Life wiki example 1 of 2 on the page llRequestUsername, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llrequestusername/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlRequestUsername
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llrequestusername.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

key owner_name_query;

default
{
    state_entry()
    {
        owner_name_query = llRequestUsername(llGetOwner());
    }

    dataserver(key queryid, string data)
    {
        if ( owner_name_query == queryid )
        {
            llSay(0, "The username of the owner of this script : " + data);
        }
    }
}
