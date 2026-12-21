// Second Life wiki example 1 of 1 on the page llDeleteKeyValue, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lldeletekeyvalue/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlDeleteKeyValue
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lldeletekeyvalue.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

key trans;
default
{
    state_entry()
    {
        trans = llDeleteKeyValue("FOO");
    }

    dataserver(key t, string value)
    {
        if (t == trans)
        {
            // our llDeleteKeyValue transaction is done
            list result = llCSV2List(value);
            if (llList2Integer(result, 0) == 1)
            {
                // the key-value pair was successfully deleted
                llSay(0, "New key-value pair was deleted");
            }
            else
            {
                // the key-value pair was not deleted
                llSay(0, "Key-value failed to delete: " + llList2String(result, 1) );
            }
        }
    }
}
