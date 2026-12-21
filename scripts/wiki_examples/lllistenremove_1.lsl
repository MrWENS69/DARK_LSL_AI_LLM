// Second Life wiki example 1 of 1 on the page llListenRemove, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllistenremove/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlListenRemove
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllistenremove.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Listen for one line of chat from the owner, echo it back to them, then stop listening
integer ListenHandle;
default
{
    state_entry()
    {
        // Start listening on channel 0, for text from owner only
        ListenHandle = llListen(0, "", llGetOwner(), "");
    }
    listen(integer channel, string name, key id, string message)
    {
        llOwnerSay(message);            // Echo the message back to the owner
        llListenRemove(ListenHandle);   // Stop listening
    }
}
