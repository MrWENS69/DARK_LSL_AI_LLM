// Second Life wiki example 1 of 1 on the page llResetOtherScript, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llresetotherscript/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlResetOtherScript
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llresetotherscript.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// the other script must be within the same prim and has to be running

default
{
    touch_start(integer num_detected)
    {
        llResetTime();
    }

    touch_end(integer num_detected)
    {
        if (llGetTime() < 3.0)
            llSay(0, "Please click & hold for at least 3.0 seconds.");
        else
            llResetOtherScript("second");
    }
}
