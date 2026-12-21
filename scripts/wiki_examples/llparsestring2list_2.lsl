// Second Life wiki example 2 of 3 on the page llParseString2List, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llparsestring2list/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlParseString2List
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llparsestring2list.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

string shoppinglist = "macaroni::pepperoni::bread#wheat::sausage#italian::coffee::syrup::apple::ice cream#strawberry#chocolate#vanilla";

default
{
    state_entry()
    {
        list items = llParseString2List(shoppinglist, ["::"], []);
        integer i = 0;
        integer j = llGetListLength(items);
        for(; i < j; ++i)
        {
            list desc = llParseString2List(llList2String(items, i), ["#"], []);
            if(llGetListLength(desc) > 1)
            {
                list types = llDeleteSubList(desc, 0, 0);
                llOwnerSay("Item: " + llList2String(desc, 0) + "  Type: " + llList2CSV(llDeleteSubList(types, -2, -1) + llDumpList2String(llList2List(types, -2, -1), " & ")));
            } else {
                llOwnerSay("Item: " + (string)desc);
            }
        }
    }
}
