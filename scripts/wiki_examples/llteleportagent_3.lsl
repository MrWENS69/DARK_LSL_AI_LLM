// Second Life wiki example 3 of 4 on the page llTeleportAgent, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llteleportagent/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlTeleportAgent
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llteleportagent.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    touch_start(integer n)
    {
        llRequestExperiencePermissions(llDetectedKey(0), "");
    }

    experience_permissions(key agent)
    {
        llTeleportAgent(agent, "Landmark", ZERO_VECTOR, ZERO_VECTOR);
    }
}
