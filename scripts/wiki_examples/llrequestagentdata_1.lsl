// Second Life wiki example 1 of 3 on the page llRequestAgentData, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llrequestagentdata/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlRequestAgentData
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llrequestagentdata.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

key owner_key;
key owner_name_query;
string owner_name;

default
{
    state_entry()
    {
        owner_key = llGetOwner();
        owner_name_query = llRequestAgentData(owner_key, DATA_NAME);
    }
    dataserver(key queryid, string data)
    {
        if ( owner_name_query == queryid )
        {
            owner_name = data;
            llSay(0, "The owner of this script is called : " + owner_name );
        }
    }
}
