// Second Life wiki example 1 of 1 on the page llReadKeyValue, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llreadkeyvalue/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlReadKeyValue
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llreadkeyvalue.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

key trans;
default
{
    state_entry()
    {
        trans = llReadKeyValue("FOO");
    }
    dataserver(key t, string value)
    {
        if (t == trans)
        {
            // our llReadKeyValue transaction is done
            if (llGetSubString(value, 0, 0) == "1")
            {
                // the key-value pair was successfully read
                llSay(0, "New key-value pair value: " + llGetSubString(value, 2, -1));
            }
            else
            {
                // the key-value pair failed to read
                integer error =  (integer)llGetSubString(value, 2, -1);
                llSay(0, "Key-value failed to read: " + llGetExperienceErrorMessage(error));
            }
        }
    }
}
