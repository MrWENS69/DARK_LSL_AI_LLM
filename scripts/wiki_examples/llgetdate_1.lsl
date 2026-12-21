// Second Life wiki example 1 of 4 on the page llGetDate, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetdate/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetDate
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetdate.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Birthday surprise
default
{
    state_entry()
    {
        llSetTimerEvent(0.1);
    }

    timer()
    {
        if(llGetDate() == "2009-02-15")
            llSetText("HAPPY BIRTHDAY!", <0,1,0>, 1.0);
        else
            llSetText("A surprise is coming...", <0,1,0>, 1.0);

        llSetTimerEvent(3600.0);  // check every hour.
    }
}
