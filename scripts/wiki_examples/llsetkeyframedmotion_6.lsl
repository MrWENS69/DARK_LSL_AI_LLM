// Second Life wiki example 6 of 7 on the page llSetKeyframedMotion, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetkeyframedmotion/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetKeyframedMotion
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetkeyframedmotion.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

integer gON;

default
{
    touch_end(integer total_number)
    {
        if (gON = !gON)
        {
            // Make repeated rotations of PI radians, each taking 1 second
            rotation r = llEuler2Rot(<0.0, 0.0, PI>);
            llSetKeyframedMotion(
                [
                    r, 1,
                    r, 1
                ],
                [KFM_DATA, KFM_ROTATION, KFM_MODE, KFM_LOOP]
            );
            return;
        }

        llSetKeyframedMotion([], []);
    }
}
