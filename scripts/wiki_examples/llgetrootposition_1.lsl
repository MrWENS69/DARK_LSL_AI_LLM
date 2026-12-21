// Second Life wiki example 1 of 2 on the page llGetRootPosition, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetrootposition/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetRootPosition
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetrootposition.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
  touch_start(integer vIntTouched) {
    string vStrMessage = "The prim with this script is ";
    if (llGetPos() != llGetRootPosition()) {
      vStrMessage += "NOT ";
    }
    llSay(PUBLIC_CHANNEL, vStrMessage + "centered on the root prim.");
  }
}
