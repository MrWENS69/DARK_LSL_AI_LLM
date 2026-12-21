// Second Life wiki example 1 of 1 on the page llDetectedVel, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lldetectedvel/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlDetectedVel
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lldetectedvel.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        // Scan once for avatars within a 96 metre radius sphere
        llSensor("", "", AGENT, 96, PI);
    }
    sensor(integer num)
    {
        // num will initially be 1 or more. When num is 1, the index of the detected avatar will be zero
        while(num--)
        {
            llOwnerSay(llDetectedName(num) + " is moving at " + (string)llVecMag(llDetectedVel(num)) + " m/s.");
        }
    }
}
