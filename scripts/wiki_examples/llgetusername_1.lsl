// Second Life wiki example 1 of 2 on the page llGetUsername, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetusername/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetUsername
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetusername.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Best viewed in Chat History (ctrl-h)
default
{
    collision_start(integer a) // Announce who collided
    {
        llSay(0, "llGetDisplayName: " + llGetDisplayName(llDetectedKey(0)) +
               "\nllGetUsername: " + llGetUsername(llDetectedKey(0)));
    }
    touch_start(integer a)
    {
        llSay(0, "llGetDisplayName: " + llGetDisplayName(llDetectedKey(0)) +
               "\nllGetUsername: " + llGetUsername(llDetectedKey(0)));
    }
}
