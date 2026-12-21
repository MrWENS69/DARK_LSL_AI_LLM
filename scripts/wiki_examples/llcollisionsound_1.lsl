// Second Life wiki example 1 of 1 on the page llCollisionSound, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llcollisionsound/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlCollisionSound
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llcollisionsound.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Play Sound When Collision Occurs With Other Object Or An AGENT
// Creator: TonyH Wrangler

string sound = "ed124764-705d-d497-167a-182cd9fa2e6c"; // uuid or name of item in inventory

default
{
    state_entry()
    {
        llCollisionSound(sound, 1.0);
    }
}
