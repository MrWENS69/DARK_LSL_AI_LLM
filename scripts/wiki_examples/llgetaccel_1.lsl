// Second Life wiki example 1 of 1 on the page llGetAccel, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetaccel/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetAccel
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetaccel.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// A very simple (and not very effective) way of keeping a physical object in place.
// If the object is moving when the script is put in the object, then the object will continue to move,
// so long as it doesn't accelerate.
// If you ever want to actually stop an object, use llMoveToTarget(llGetPos(), .1)
default {
    moving_start() {
        vector ac;
        // Go forever
        while(llVecMag(ac = llGetAccel()) > .001) { // We're accelerating...
            llApplyImpulse(-ac, 0); // Slow us down.
        }
    }
}
