// Second Life wiki example 8 of 8 on the page llFrand, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llfrand/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlFrand
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llfrand.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

float random_exponential(float mean_value)
{
    return -mean_value * llLog(llFrand(1.0));
}

// Example usage in timer:
default
{
    state_entry()
    {
        float time_between_rain = random_exponential(7.0 * 24.0 * 60.0 * 60.0);
        llSetTimerEvent(time_between_rain);
    }
}
