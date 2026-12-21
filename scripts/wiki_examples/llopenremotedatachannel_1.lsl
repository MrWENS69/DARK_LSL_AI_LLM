// Second Life wiki example 1 of 1 on the page llOpenRemoteDataChannel, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llopenremotedatachannel/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlOpenRemoteDataChannel
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llopenremotedatachannel.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        llOpenRemoteDataChannel();
    }
    changed(integer c)
    {
        if(c & (CHANGED_REGION | CHANGED_TELEPORT))
            llOpenRemoteDataChannel();
    }
    remote_data( integer event_type, key channel, key message_id, string sender, integer idata, string sdata )
    {
        if (event_type == REMOTE_DATA_CHANNEL) { // channel created
        }
    }
}
