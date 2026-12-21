// Second Life wiki example 1 of 1 on the page llList2String, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllist2string/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlList2String
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllist2string.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// This code demonstrates the differences in typecasting in LSL
// and demonstrates how to use the llList2* functions.
// Best viewed in Chat History (Ctrl+H)

default {
    state_entry() {
        list my_list = ["a", "0xFF", "0xFF.FF", "1.0e3", 1, 2.0, <1,2,3>, <1,2,3,4>, llGetOwner()];
        integer i = 0;
        integer end = llGetListLength(my_list);

        for (; i < end; ++i) {
            llOwnerSay("string=" + llList2String(my_list, i)
                        + "\n   integer=" + (string)llList2Integer(my_list, i) + " OR " + (string)((integer)llList2String(my_list, i))
                        + "\n   float=" + (string)llList2Float(my_list, i) + " OR " + (string)((float)llList2String(my_list, i))
                        + "\n   vector=" + (string)llList2Vector(my_list, i) + " OR " + (string)((vector)llList2String(my_list, i))
                        + "\n   rot=" + (string)llList2Rot(my_list, i) + " OR " + (string)((rotation)llList2String(my_list, i))
                        + "\n   key=" + (string)llList2Key(my_list, i) + " OR " + (string)((key)llList2String(my_list, i)));
        }
    }
}
