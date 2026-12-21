// Second Life wiki example 1 of 4 on the page llLookAt, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllookat/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlLookAt
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllookat.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

//Causes Object to look at nearest Avatar.
default
{
    state_entry()
    {
        llSensorRepeat("", "", AGENT, 20.0, PI, 0.2);
    }

    sensor(integer total_number)
    {
        llLookAt( llDetectedPos(0) + <0.0, 0.0, 1.0>, 3.0, 1.0 );
    }
}
