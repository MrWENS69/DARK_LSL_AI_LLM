// Second Life wiki example 1 of 1 on the page llStopMoveToTarget, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llstopmovetotarget/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlStopMoveToTarget
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llstopmovetotarget.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

integer gLockPrimInPlace;

default
{
    on_rez(integer sp)
    {
        llResetScript();
    }

    state_entry()
    {
        llStopMoveToTarget();
        llSetStatus(STATUS_PHYSICS, TRUE);
    }

    touch_start(integer total_number)
    {
        if (llDetectedKey(0) != llGetOwner())
        {
            return;
        }

        if (!llGetStatus(STATUS_PHYSICS))
        {
            llOwnerSay("Locking or unlocking position works only for physical objects.");
            return;
        }

        gLockPrimInPlace = !gLockPrimInPlace;
        if (gLockPrimInPlace)
        {
            llMoveToTarget(llGetPos(), 0.05);
            llOwnerSay("Locked in place.");
        }
        else
        {
            llStopMoveToTarget();
            llOwnerSay("Unlocked.");
        }
    }
}
