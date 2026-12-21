// Second Life wiki example 1 of 1 on the page llCreateKeyValue, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llcreatekeyvalue/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlCreateKeyValue
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llcreatekeyvalue.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

key trans;
default
{
    touch_start(integer total_number)
    {
        trans = llCreateKeyValue("FOO", "BAR");
    }

    dataserver(key t, string value)
    {
        if (t == trans)
        {
            // our llCreateKeyValue transaction is done
            integer result = (integer)llGetSubString(value, 0, 0);
            if (result == 1)
            {
                // the key-value pair was successfully created
                llSay(0, "New key-value pair was created");
            }
            else
            {
                // the key-value pair was not created
                integer error = (integer)(llGetSubString(value, 2, -1));
                llSay(0, "Key-value failed to create: " + llGetExperienceErrorMessage(error));
            }
        }
    }
}
