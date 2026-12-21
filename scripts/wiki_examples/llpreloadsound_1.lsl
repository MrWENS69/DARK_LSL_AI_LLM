// Second Life wiki example 1 of 1 on the page llPreloadSound, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llpreloadsound/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlPreloadSound
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llpreloadsound.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

string sound = "name or uuid"; // sound in inventory or UUID of a sound

default
{
    on_rez(integer start_param)
    {
        llSetText("Preloading....", <1, 0, 0>, 1);
        llPreloadSound(sound);
        llSetText("Touch To Play", <1, 1, 1>, 1);
    }

    touch_start(integer num_detected)
    {
        llPlaySound(sound, 1.0);
    }
}
