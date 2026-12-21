// Second Life wiki example 2 of 2 on the page llGetEnergy, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetenergy/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetEnergy
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetenergy.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry() {
        // Wait for object to recover nearly full energy before starting
        do {
            llSleep(0.5);
        } while (llGetEnergy() < 0.998);
        llOwnerSay("Object has recovered to " + (string)llGetEnergy() + " energy");
    }
}
