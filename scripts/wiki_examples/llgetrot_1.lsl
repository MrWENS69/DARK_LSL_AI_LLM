// Second Life wiki example 1 of 1 on the page llGetRot, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetrot/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetRot
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetrot.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Rotates an object to face the nearest cardinal direction (N,E,S,W)
// Assumes build is aligned to root object facing

default {
  state_entry() {
    llSay(0, "Rotate me in edit, then touch to make me face the nearest compass point");
  }

  touch_start(integer vIntTouches) {
    // Convert our rotation to x/y/z radians
    vector vRadBase = llRot2Euler(llGetRot());
    // Round the z-axis to the nearest 90deg (PI_BY_TWO = 90deg in radians)
    llSetRot(llEuler2Rot(<0.0, 0.0, llRound(vRadBase.z / PI_BY_TWO) * PI_BY_TWO>));
  }
}
