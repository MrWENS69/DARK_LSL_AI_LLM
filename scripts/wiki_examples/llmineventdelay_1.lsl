// Second Life wiki example 1 of 3 on the page llMinEventDelay, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llmineventdelay/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlMinEventDelay
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llmineventdelay.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        llMinEventDelay(5.0);
    }
    touch(integer detected)
    {
        llSay(0, "Touched.");
        // Without the event delay set, touch events would cause the screen to fill
        // with "Touched" if you held down the mouse button continuously.
    }
}
