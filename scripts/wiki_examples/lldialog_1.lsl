// Second Life wiki example 1 of 8 on the page llDialog, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lldialog/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlDialog
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lldialog.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        integer dialog_channel = PUBLIC_CHANNEL;

        llDialog(llGetOwner(), "This is a message", ["A", "B", "C", "D"], dialog_channel);

        llListen(dialog_channel, "", llGetOwner(), "");
    }

    listen(integer channel, string name, key id, string message)
    {
        llOwnerSay("Heard: " + message);
    }
}
