// Second Life wiki example 2 of 4 on the page llApplyImpulse, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llapplyimpulse/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlApplyImpulse
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llapplyimpulse.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

//  Rez an object, and drop this script in it.
//  This will launch it at the owner.

default
{
    state_entry()
    {
        key ownerKey = llGetOwner();
        vector ownerPosition = llList2Vector(llGetObjectDetails(ownerKey, [OBJECT_POS]), 0);

        //  if the owner is not in the sim, stop fooling around
        if (llGetAgentSize(ownerKey) == ZERO_VECTOR)
            return;

        //  else
        llSetStatus(STATUS_PHYSICS, TRUE);

        vector objectPosition = llGetPos();
        vector direction = llVecNorm(ownerPosition - objectPosition);

        llApplyImpulse(direction * llGetMass(), 0);
    }
}
