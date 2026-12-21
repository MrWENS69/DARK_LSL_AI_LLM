// Second Life wiki example 1 of 1 on the page llSetCameraAtOffset, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetcameraatoffset/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetCameraAtOffset
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetcameraatoffset.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Set the seated avatar looking at an arbitrary direction
// Look over the avatar's shoulders from behind once it sits down

back_view(float degrees)
{
    rotation sitRot = llAxisAngle2Rot(<0, 0, 1>, degrees * DEG_TO_RAD);

    llSitTarget(<0, 0, 0.1>, sitRot);

    llSetCameraEyeOffset(<-2, 0, 1> * sitRot);
    llSetCameraAtOffset(<2, 0, 1> * sitRot);
}

default
{
    state_entry()
    {
        back_view( 208 );
        llSay(0, "Please sit down");
    }
}
