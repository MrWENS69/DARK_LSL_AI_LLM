// Second Life wiki example 1 of 1 on the page llTeleportAgentHome, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llteleportagenthome/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlTeleportAgentHome
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llteleportagenthome.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        // floattext is red and opaque
        llSetText("Don't touch me!", <1.0, 0.0, 0.0>, 1.0);
    }

    touch_start(integer num_detected)
    {
        key id = llDetectedKey(0);

        llTeleportAgentHome(id);
    }
}
