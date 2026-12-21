// Second Life wiki example 1 of 1 on the page llDetectedOwner, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lldetectedowner/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlDetectedOwner
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lldetectedowner.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    collision_start(integer num_detected)
    {
        string output =
            "\nkey of colliding object's owner ... or the colliding avatar: " + (string)llDetectedOwner(0)
            + "\nkey of this object's owner: " + (string)llGetOwner()
            + "\nname of colliding object/avatar: " + llDetectedName(0)
            + "\nkey of colliding object/avatar: " + (string)llDetectedKey(0)
            + "\nkey of the prim containing this script: " + (string)llGetKey()
            + "\nkey of this object's root prim: " + (string)llGetLinkKey(LINK_ROOT);
        llSay(0, output);
    }
}
