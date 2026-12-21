// Second Life wiki example 2 of 3 on the page llRezObjectWithParams, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llrezobjectwithparams/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlRezObjectWithParams
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llrezobjectwithparams.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    touch_start(integer total_number)
    {
        llRezObjectWithParams("Object", [
            REZ_FLAGS, REZ_FLAG_TEMP | REZ_FLAG_PHANTOM,
            REZ_POS, <0,0,1>, TRUE, TRUE,
            REZ_OMEGA, <0,0,1>, TRUE, 0.5, PI
        ]);
    }
}
