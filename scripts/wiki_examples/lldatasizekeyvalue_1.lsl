// Second Life wiki example 1 of 1 on the page llDataSizeKeyValue, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lldatasizekeyvalue/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlDataSizeKeyValue
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lldatasizekeyvalue.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

key trans;

default
{
    state_entry()
    {
        trans = llDataSizeKeyValue();
    }

    dataserver( key _t, string _value )
    {
        if ( _t == trans )
        {
            // our llDataSizeKeyValue transaction is done
            list result = llCSV2List( _value );
            if ( llList2Integer( result, 0 ) == 1 )
            {
                // data size retrieved
                llSay( 0, "Space in use: " + llList2String( result, 1 ) );
                llSay( 0, "Total space:  " + llList2String( result, 2 ) );
            }
            else
            {
                // data size check failed
                llSay( 0, "Key-value failed to check size: " + llList2String( result, 1 ) );
            }
        }
    }
}
