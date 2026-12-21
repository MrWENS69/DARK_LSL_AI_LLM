// Second Life wiki example 1 of 1 on the page llSetSoundQueueing, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetsoundqueueing/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetSoundQueueing
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetsoundqueueing.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        llPreloadSound("SoundName1"); // This loads the sounds into all in range viewers and cuts delay between sounds.
        llPreloadSound("SoundName2"); // All sound parameters can be the name of a sound in the prim's inventory or a UUID of a sound
        llPreloadSound("SoundName3");  // This sound will be skipped, as the queue is only 1 level deep.
    }
    touch_start(integer detected)
    {
        llSetSoundQueueing(TRUE); // Set to TRUE for queueing and SoundName2 plays after SoundName1 has ended.
        // Set to FALSE only the second will be played since the prim has only one sound emitter and the second was called last.
        // Can be set anywhere within the script (if within an event it will activate when the event is triggered).
        llPlaySound("SoundName1", 1.0);
        llPlaySound("SoundName2", 1.0);
        llPlaySound("SoundName3", 1.0); // This sound isn't played as the queue is already full, so this is discarded.
    }
}
