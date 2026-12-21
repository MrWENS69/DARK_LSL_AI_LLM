// Second Life wiki example 1 of 8 on the page llFrand, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llfrand/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlFrand
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llfrand.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        float randomFloat = 10.0 + llFrand(-5.0);
        llSay(0, (string) randomFloat);
    }
}
