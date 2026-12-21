// Second Life wiki example 5 of 5 on the page llSetLinkAlpha, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetlinkalpha/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetLinkAlpha
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetlinkalpha.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

list PrimList = ["ALL"];
// Start our prim list with a dummy entry, so that the index into this list will correspond directly to the link number
// By making the dummy entry 'ALL' we provide a match for that option too

default
{
    changed (integer change)
    {
        if (change & CHANGED_LINK)
            llResetScript();
    }

    state_entry()
    {
        integer PrimCount = llGetNumberOfPrims();
        llListen(37, "", NULL_KEY, "");
        integer i;
        for (i = 1; i <= PrimCount; ++i)
            PrimList += llToUpper(llGetLinkName(i));
    }

    listen(integer channel, string name, key id, string msg)
    {
        list TempList = llCSV2List(llToUpper(msg));
        integer ListLen = llGetListLength(TempList);
        integer alpha = (llList2String(TempList, 0) == "SHOW");
        // 'SHOW' sets selected prims visible, otherwise set them transparent
        // e.g.  HIDE,PLATE,SPOON,NAPKIN            <---- makes named prims invisible
        // e.g.  SHOW,ALL                             <---- makes all prims visible

        integer i;
        for (i = 1; i < ListLen; ++i)
        {
            string ThisPrim = llStringTrim(llList2String(TempList, i), STRING_TRIM);
            integer LinkNumber = llListFindList(PrimList, [ThisPrim]);
            if (~LinkNumber)    // i.e. if LinkNumber != -1
            {
                if (!LinkNumber)
                    LinkNumber = LINK_SET;
                llSetLinkAlpha(LinkNumber, alpha, ALL_SIDES);
            }
        }
    }
}
