// Second Life wiki example 2 of 4 on the page llGetPrimitiveParams, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetprimitiveparams/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetPrimitiveParams
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetprimitiveparams.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

integer AreAllPrimsAreGlowing()
{
    //The root prim is either link number is 0 or 1
    //It is only zero if it is a single prim object with no avatars sitting on it.
    //llGetNumberOfPrims() returns the number of prims and seated avatars.
    integer link = llGetNumberOfPrims() > 1;

    //We want to loop over all prims but not avatars, so we need to know how many prims there are.
    //Fortunately the avatars are added to the end of the link set, their link numbers always come after the last prim.
    //llGetObjectPrimCount(llGetKey()) only returns only the number of prims, it doesn't count avatars.
    //To determine the upper bound, we need to take into consideration the link number of the root prim.
    integer end = link + llGetObjectPrimCount(llGetKey());

    for(;link < end; ++link)//loop through all prims
    {
        if( llListStatistics(LIST_STAT_MAX, llGetLinkPrimitiveParams(link, [PRIM_GLOW, ALL_SIDES])) <= 0.0)
        {//we can exit early because we know that if this value is less than or equal to zero, so will the minimum
            return FALSE;
        }
    }
    //we didn't find a single value that was less than or equal to zero, QED, they are all greater than zero.
    return TRUE;
}

default
{
    touch_start(integer num_detected)
    {
        if(AreAllPrimsAreGlowing())
            llSay(0, "All prims glowing.");
        else
            llSay(0, "Not all prims glowing.");
    }
}
