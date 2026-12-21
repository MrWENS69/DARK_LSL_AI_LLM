// Second Life wiki example 2 of 2 on the page llList2ListStrided, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllist2liststrided/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlList2ListStrided
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllist2liststrided.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

list menu = ["1", "one", "2", "two", "3", "three"];
default
{
    state_entry()
    {
        llListen(10, "", llGetOwner(), "");
    }
    touch_start(integer detected)
    {
        list buttons = llList2ListStrided(menu, 0, -1, 2);
        llDialog(llDetectedKey(0), "choose a number", buttons, 10);
    }
    listen(integer channel, string obj, key id, string message)
    {
        integer index = llListFindList(menu, [message]);
        if (index != -1)
        {
            llOwnerSay("you chose " + llList2String(menu, index + 1) + " (" + message + ")");
        }
    }
}
