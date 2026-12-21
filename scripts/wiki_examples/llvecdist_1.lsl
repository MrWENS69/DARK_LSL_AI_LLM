// Second Life wiki example 1 of 2 on the page llVecDist, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llvecdist/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlVecDist
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llvecdist.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    state_entry()
    {
        vector input_1 = <1.0,2.0,3.0>;
        vector input_2 = <3.0,2.0,1.0>;
        llOwnerSay("The distance between " + (string) input_1 +
            " and " + (string) input_2 + " is: "+(string)llVecDist(input_1, input_2) );
    }
}
