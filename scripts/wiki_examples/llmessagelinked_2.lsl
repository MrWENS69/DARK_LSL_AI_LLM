// Second Life wiki example 2 of 4 on the page llMessageLinked, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llmessagelinked/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlMessageLinked
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llmessagelinked.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

Message_Control(integer l, integer n) // Message_Total_Lack_Of_Control
{
    integer r = (++n); // Increment the value of n.
    llMessageLinked( l, r, "", ""); // Send the result to l
}

default
{
    state_entry()
    {
        Message_Control(LINK_SET, 0); // Tell all the scripts in the object that we have state_entered.
    }
    link_message(integer Sender, integer Number, string String, key Key) // This script is in the object too.
    {
        Message_Control(Sender, Number); // No filtering condition exists.
        llOwnerSay(((string)Number)); // Look at all the pretty numbers!
    }
}
