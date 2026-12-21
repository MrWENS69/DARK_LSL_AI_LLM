// Second Life wiki example 1 of 1 on the page llGetNextEmail, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetnextemail/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetNextEmail
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetnextemail.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        llOwnerSay("My email address is: " + (string)llGetKey() + "@lsl.secondlife.com");

        // check every half minute
        llSetTimerEvent(30.0);
    }

    timer()
    {
        //Check for emails
        llGetNextEmail("", "");
    }

    email(string time, string address, string subj, string message, integer num_left)
    {
          llOwnerSay("I got an email: " + subj + "\n" + message);
     }
}
