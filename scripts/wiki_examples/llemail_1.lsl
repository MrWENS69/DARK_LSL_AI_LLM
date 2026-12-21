// Second Life wiki example 1 of 8 on the page llEmail, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llemail/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlEmail
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llemail.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

string emailAddress = "somebody@example.com";
string emailHeader = "Someone touched me!";

default
{
    touch_start(integer num_detected)
    {
        // llSay(PUBLIC_CHANNEL, "Sending eMail report now, this will take ~20 seconds.");

        key id = llDetectedKey(0);
        string name = llDetectedName(0);

        llEmail(emailAddress, emailHeader,
            "I was touched by: '" + name + "' (" + (string)id + ").");

        // llSay(PUBLIC_CHANNEL, "Email has been sent.");
    }
}
