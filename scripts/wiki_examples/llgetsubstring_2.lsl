// Second Life wiki example 2 of 2 on the page llGetSubString, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetsubstring/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetSubString
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetsubstring.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Display SL time without using 'if' statements
default
{
    state_entry()
    {
        // Synchronize our clock to a fraction of a second
        float fnow = llGetWallclock();
        while (fnow == llGetWallclock())   ;   // await a change in seconds

        llSetTimerEvent(1.0);
    }

    timer()
    {
        integer seconds = (integer) llGetWallclock();
        integer minutes = seconds / 60;
        seconds = seconds % 60;
        integer hours = minutes / 60;
        minutes = minutes % 60;

        string stringHours   = llGetSubString("0" + (string)hours,   -2, -1);
        string stringMinutes = llGetSubString("0" + (string)minutes, -2, -1);
        string stringSeconds = llGetSubString("0" + (string)seconds, -2, -1);

        string time = stringHours + ":" + stringMinutes + ":" + stringSeconds;

        llSetText(time, <1.0, 1.0, 1.0>, 1.0);
    }
}
