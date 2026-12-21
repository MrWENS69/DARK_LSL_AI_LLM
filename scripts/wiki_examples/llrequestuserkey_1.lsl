// Second Life wiki example 1 of 1 on the page llRequestUserKey, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llrequestuserkey/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlRequestUserKey
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llrequestuserkey.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

key name_key_query;
default
{
   state_entry()
   {
       name_key_query = llRequestUserKey("rider.linden");
   }

   dataserver(key queryid, string data)
   {
       if ( name_key_query == queryid )
       {
           llSay(0, "The key for this user is : " + data);
       }
   }
}
