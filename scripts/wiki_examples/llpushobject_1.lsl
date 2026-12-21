// Second Life wiki example 1 of 1 on the page llPushObject, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llpushobject/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlPushObject
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llpushobject.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Pushes the collided object or avatar.
default
{
    collision_start(integer num_detected)
    {
        llPushObject(llDetectedKey(0),<0,0,100>, <0,0,100>, TRUE);
    }
}
