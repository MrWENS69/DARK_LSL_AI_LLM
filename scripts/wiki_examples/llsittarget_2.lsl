// Second Life wiki example 2 of 4 on the page llSitTarget, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsittarget/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSitTarget
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsittarget.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    // Place in any prim large enough to sit on at any angle
    // Click once to choose a place to sit, a second time to sit there
    touch_start(integer num) {
        vector pos   = llDetectedTouchPos(0);        // Use touch to set sit target
        vector lft   = llDetectedTouchBinormal(0);   // Use normals to rotate avatar to
        vector up    = llDetectedTouchNormal(0);     // sit upright
        rotation rot = llAxes2Rot(lft % up, lft, up) / llGetRot();  // Rotate avatar to stand there
        vector siz   = llGetAgentSize(llDetectedKey(0));
        pos += 0.65 * siz.z * up;       // Places avatar's feet close to the surface
        pos = (pos - llGetPos()) / llGetRot();  // llSitTarget expects local coordinates
        if (rot != ZERO_ROTATION) pos -= <0.0, 0.0, 0.4>;  // Workaround for rotation bug
        llSitTarget(pos, rot);
        llSetClickAction(CLICK_ACTION_SIT);   // Switch to sit for second click
    }

    changed(integer change) {
        if (llAvatarOnSitTarget() == NULL_KEY) {      // If they unsit,
            llSetClickAction(CLICK_ACTION_TOUCH);   // Go back to click mode
        }
    }
}
