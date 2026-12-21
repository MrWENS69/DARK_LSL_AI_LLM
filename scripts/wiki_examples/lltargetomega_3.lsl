// Second Life wiki example 3 of 4 on the page llTargetOmega, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lltargetomega/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlTargetOmega
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lltargetomega.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Rotates very slowly around a cylinder's local or global Z axis
// Good for making a propeller that rotates regardless of initial orientation

default {
    state_entry() {
        llTargetOmega(llRot2Up(llGetLocalRot()), PI, 1.0);
    }
}
