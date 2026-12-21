// Second Life wiki example 1 of 2 on the page llAdjustSoundVolume, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lladjustsoundvolume/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlAdjustSoundVolume
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lladjustsoundvolume.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        llListen(42, "", llGetOwner(), "");
    }

    listen(integer chan, string name, key id, string msg)
    {
        float value = (float)msg;
        llAdjustSoundVolume(value);
        llOwnerSay("Volume set to: " + (string)value + " of 1.0");
    }
}
