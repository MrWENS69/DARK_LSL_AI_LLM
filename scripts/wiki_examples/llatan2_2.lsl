// Second Life wiki example 2 of 3 on the page llAtan2, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llatan2/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlAtan2
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llatan2.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
  state_entry()
  {
    float num1 = llFrand(100.0);
    float num2 = llFrand(100.0);

    llOwnerSay("y = " + (string)num1);
    llOwnerSay("x = " + (string)num2);

    llOwnerSay("The arctangent of y divided by x is " + (string)llAtan2(num1, num2));
  }
}
