// Second Life wiki example 2 of 2 on the page llGetRootRotation, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetrootrotation/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetRootRotation
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetrootrotation.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
  state_entry() {
    // Rotate 45 degrees about Y-axis
    rotation globalRot = llEuler2Rot(<0.0, 45.0, 0.0> * DEG_TO_RAD);
    llSetLocalRot(globalRot / llGetRootRotation());
  }
}
