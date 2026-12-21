// Second Life wiki example 1 of 1 on the page llVecNorm, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llvecnorm/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlVecNorm
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llvecnorm.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    state_entry()
    {
        vector input = <1.0,2.0,3.0>;
        llSay(0,"The unit vector on "+(string)input+" is: "+(string)llVecNorm(input) );
    }
}
