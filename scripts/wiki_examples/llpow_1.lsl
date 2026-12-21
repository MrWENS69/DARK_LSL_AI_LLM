// Second Life wiki example 1 of 1 on the page llPow, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llpow/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlPow
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llpow.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    state_entry() {
        llOwnerSay("llPow(5, .5) (" + (string)llPow(5, .5) + ") is equal to llSqrt(5) ("
                    + (string)llSqrt(5) + ").");
    }
}
