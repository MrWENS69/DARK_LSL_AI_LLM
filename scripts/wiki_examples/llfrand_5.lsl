// Second Life wiki example 5 of 8 on the page llFrand, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llfrand/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlFrand
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llfrand.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Generate a random integer from 0 to 499,999,999 inclusive
default
{
    state_entry()
    {
        integer rand = (integer)llFrand(500)*1000000 + (integer)llFrand(1000000);
        llOwnerSay("Random number: " + (string)rand);
    }
}
