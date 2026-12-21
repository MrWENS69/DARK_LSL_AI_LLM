// Second Life wiki example 2 of 2 on the page llGetVel, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetvel/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetVel
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetvel.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

//A very simple (and not very effective) way of keeping a physical object in place.
//If you ever want to actually stop an object, use llMoveToTarget(llGetPos(), .1)

default
{
    state_entry()
    {
        vector spd;
        {
            @loop;
            if (llVecMag(spd = llGetVel()) > .001)
            { //We're accelerating...
                llApplyImpulse(-spd, 0); //Slow us down.
            }
        jump loop;
        }
    }
}//Written by Xaviar Czervik
