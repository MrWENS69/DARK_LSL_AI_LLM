// Second Life wiki example 2 of 3 on the page llLog, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllog/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlLog
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllog.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

float findexp(float result, float base)
{
    return llLog(result)/llLog(base);
}

default
{
    touch_start(integer total_number)
    {
        llSay(0, (string)findexp(8.0, 2.0));
        // returns 3.0
    }
}
