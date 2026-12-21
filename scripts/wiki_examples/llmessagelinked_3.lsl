// Second Life wiki example 3 of 4 on the page llMessageLinked, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llmessagelinked/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlMessageLinked
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llmessagelinked.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    // Quick and dirty debugging link_messages
    link_message(integer sender_num, integer num, string msg, key id)
    {
        llSay(DEBUG_CHANNEL, llList2CSV([sender_num, num, msg, id]));
    }
}
