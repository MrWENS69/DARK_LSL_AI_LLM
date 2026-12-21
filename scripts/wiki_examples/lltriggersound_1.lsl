// Second Life wiki example 1 of 1 on the page llTriggerSound, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lltriggersound/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlTriggerSound
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lltriggersound.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// When touched, object containing this script will trigger the sound entered.
// This function allows object to trigger sound even if attached to an avatar (AGENT)
// Creator: TonyH Wrangler

string sound = "ed124764-705d-d497-167a-182cd9fa2e6c"; // uuid or name of item in inventory

default
{
    touch_start(integer total_num)
    {
        llTriggerSound(sound, 1.0);
    }
}
