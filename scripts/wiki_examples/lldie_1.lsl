// Second Life wiki example 1 of 3 on the page llDie, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lldie/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlDie
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lldie.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        llSetText("<!-- touch to kill -->", <1.0, 0.0, 0.0>, 1.0);
    }

    touch_start(integer num_detected)
    {
        llSay(0, "Good bye, cruel world!");
        llDie();
    }
}
