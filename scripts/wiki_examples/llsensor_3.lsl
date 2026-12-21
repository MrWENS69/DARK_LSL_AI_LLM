// Second Life wiki example 3 of 3 on the page llSensor, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsensor/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSensor
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsensor.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    touch_start(integer total_number)
    {
        llSensor("", NULL_KEY, AGENT, 30.0, PI);
    }

    sensor(integer detected)
    {
        while(detected--)
        {
            llOwnerSay(llDetectedName(detected));
        }
    }
}
