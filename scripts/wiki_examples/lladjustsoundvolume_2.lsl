// Second Life wiki example 2 of 2 on the page llAdjustSoundVolume, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lladjustsoundvolume/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlAdjustSoundVolume
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lladjustsoundvolume.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    collision_start(integer p)
    {
        llPlaySound("5df2e97f-d3ab-9a80-7063-69007470a182", 1.0);
        llAdjustSoundVolume(1.0);
        llSetTimerEvent(0.2); //In 0.2 seconds, will reduce the volume of the currently playing audio.
    }
    timer(){
        llAdjustSoundVolume(0.1);
        llSetTimerEvent(0.0);
    }
}
