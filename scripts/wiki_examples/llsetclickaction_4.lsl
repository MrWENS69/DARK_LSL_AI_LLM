// Second Life wiki example 4 of 5 on the page llSetClickAction, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetclickaction/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetClickAction
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetclickaction.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Simple tipjar

default
{
    state_entry()
    {
        llSetClickAction(CLICK_ACTION_PAY);

        // Enable edit field to put own amount, all quick-pay-buttons hidden
        llSetPayPrice(PAY_DEFAULT, [PAY_HIDE, PAY_HIDE, PAY_HIDE, PAY_HIDE]);
    }

    money(key id, integer amount)
    {
        string name = llKey2Name(id);

        llInstantMessage(id, "Thank you for the tip, " + name + "!");
    }
}
