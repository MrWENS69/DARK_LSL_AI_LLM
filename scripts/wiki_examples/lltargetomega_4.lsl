// Second Life wiki example 4 of 4 on the page llTargetOmega, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lltargetomega/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlTargetOmega
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lltargetomega.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// To make an object return to its initial rotation when target omega stops,
// first make the object rotate both client side and server side.
// Then, when you stop llTargetOmega, reset server side rotation.

integer iOn;
integer iStep;

default {
    touch_start(integer total_number) {
        iOn = !iOn;
        if (iOn) {
            llTargetOmega(<0.0,0.0,1.0>, PI/8, 1.0);  // Start rotating client side
            llSetTimerEvent(1.0);  // Start timer to rotate server side
        } else {
            llTargetOmega(<0.0,0.0,1.0>, 0.0, 0.0);  // Stop client side rotation
            llSetTimerEvent(0.0);   // Stop timer and server side rotation
            llSetRot(ZERO_ROTATION); // Set server side rotation to <0.0,0.0,0.0>
            iStep = 0;
        }
    }

    timer() {
        llSetRot(llAxisAngle2Rot(<0.0,0.0,1.0>, ++iStep * PI/8)); // Rotate at same speed
    }
}
