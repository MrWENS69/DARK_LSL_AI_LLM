// Second Life wiki example 1 of 1 on the page llCeil, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llceil/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlCeil
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llceil.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
   state_entry()
   {
       llSay(0, "The ceil value of -4.5 is: " + (string)llCeil(-4.5));
//              "The ceil value of -4.5 is: -4"

       llSay(0, "The ceil value of -4.9 is: " + (string)llCeil(-4.9));
//              "The ceil value of -4.9 is: -4"

       llSay(0, "The ceil value of -4.1 is: " + (string)llCeil(-4.1));
//              "The ceil value of -4.1 is: -4"

       llSay(0, "The ceil value of 4.5 is: " + (string)llCeil(4.5));
//              "The ceil value of 4.5 is: 5"

       llSay(0, "The ceil value of 4.9 is: " + (string)llCeil(4.9));
//              "The ceil value of 4.9 is: 5"

       llSay(0, "The ceil value of 4.1 is: " + (string)llCeil(4.1));
//              "The ceil value of 4.1 is: 5"
    }
}
