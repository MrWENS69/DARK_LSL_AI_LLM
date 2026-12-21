// Second Life wiki example 2 of 2 on the page llGetDisplayName, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetdisplayname/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetDisplayName
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetdisplayname.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Best viewed in Chat History (ctrl-h)
default
{
    collision_start(integer a) //Announce who collided
    {
        llSay(0, "llGetDisplayName: " + llGetDisplayName(llDetectedKey(0)) +
                 "\nllDetectedName: " + llDetectedName(0));
    }
    touch_start(integer a)
    {
        llSay(0, "llGetDisplayName: " + llGetDisplayName(llDetectedKey(0)) +
                 "\nllDetectedName: " + llDetectedName(0));
    }
}
