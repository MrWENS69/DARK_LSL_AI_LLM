// Second Life wiki example 2 of 8 on the page llDialog, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lldialog/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlDialog
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lldialog.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

integer gListener; // Identity of the listener

default
{
    touch_start(integer total_number)
    {
        // Kill off any outstanding listener
        llListenRemove(gListener);

        key user = llDetectedKey(0);

        // Set up listener before issuing the dialog
        gListener = llListen(-99, "", user, "");

        llDialog(user, "\nDo you wish for this prim to die?", ["Yes", "No"], -99);

        // Start a one-minute timer
        llSetTimerEvent(60.0);
    }

    listen(integer chan, string name, key id, string msg)
    {
        if (msg == "Yes")
            llDie();

        // Make the timer fire immediately for clean-up
        llSetTimerEvent(0.1);
    }

    timer()
    {
        llListenRemove(gListener);
        llSetTimerEvent(0);
    }
}
