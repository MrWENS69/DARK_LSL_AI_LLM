// Second Life wiki example 3 of 3 on the page llDumpList2String, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lldumplist2string/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlDumpList2String
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lldumplist2string.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    state_entry() {
        list my_list = [1, 2.0, "a string", llGetOwner()];
        llOwnerSay("<" + llDumpList2String(my_list, "><") + ">");
        //says: "<1><2.000000><a string><a822ff2b-ff02-461d-b45d-dcd10a2de0c2>"
    }
}
