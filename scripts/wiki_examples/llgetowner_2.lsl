// Second Life wiki example 2 of 4 on the page llGetOwner, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetowner/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetOwner
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetowner.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    changed(integer change)
    {
        if (change & CHANGED_OWNER)
            llResetScript();
    }

    state_entry()
    {
        key owner = llGetOwner();
        llInstantMessage(owner, "Only you can hear me. Isn't that eerie.");
    }
}
