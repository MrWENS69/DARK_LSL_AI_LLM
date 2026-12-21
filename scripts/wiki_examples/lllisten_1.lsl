// Second Life wiki example 1 of 3 on the page llListen, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllisten/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlListen
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllisten.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

//  Says beep to owner the first-time owner says something in main chat
//  and then stops listening

integer listenHandle;

remove_listen_handle()
{
    llListenRemove(listenHandle);
}

default
{
    state_entry()
    {
        //  target only the owner's chat on channel 0 (PUBLIC_CHANNEL)
        listenHandle = llListen(0, "", llGetOwner(), "");
    }

    listen(integer channel, string name, key id, string message)
    {
        //  we filtered to only listen on channel 0
        //  to the owner's chat in the llListen call above

        llOwnerSay("beep");

        //  stop listening until script is reset
        remove_listen_handle();
    }

    on_rez(integer start_param)
    {
        llResetScript();
    }

    changed(integer change)
    {
        if (change & CHANGED_OWNER)
        {
            llResetScript();
        }
    }
}
