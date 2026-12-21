// Second Life wiki example 1 of 1 on the page llEdgeOfWorld, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lledgeofworld/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlEdgeOfWorld
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lledgeofworld.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

//--// Tells if there are neighboring sims on touch //--//

default {
  touch_start(integer vIntTouched) {
    vector vPosObject = llGetPos();
    if (!llEdgeOfWorld(vPosObject, <0.0, 1.0, 0.0>)) {
      llOwnerSay("There is a Sim to the North");
    }
    if (!llEdgeOfWorld(vPosObject, <1.0, 0.0, 0.0>)) {
      llOwnerSay("There is a Sim to the East");
    }
    if (!llEdgeOfWorld(vPosObject, <0.0, -1.0, 0.0>)) {
      llOwnerSay("There is a Sim to the South");
    }
    if (!llEdgeOfWorld(vPosObject, <-1.0, 0.0, 0.0>)) {
      llOwnerSay("There is a Sim to the West");
    }
  }
}
