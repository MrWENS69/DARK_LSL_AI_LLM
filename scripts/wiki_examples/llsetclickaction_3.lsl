// Second Life wiki example 3 of 5 on the page llSetClickAction, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetclickaction/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetClickAction
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetclickaction.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Remember you'll have to set a price
// in the general tab of the edit window
// for your object before using this script

default
{
    state_entry()
    {
        llSetClickAction(CLICK_ACTION_BUY);
        llRemoveInventory(llGetScriptName());
    }
}
