// Second Life wiki example 4 of 4 on the page llCastRay, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llcastray/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlCastRay
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llcastray.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

integer filter;  // default is 0

default
{
    state_entry()
    {
        string ownerName = llKey2Name(llGetOwner());
        llOwnerSay("Hello, " + ownerName + "!");
    }

    touch_start(integer total_number)
    {
        vector start = llGetPos();
        vector end = start - <0.0, -25.0, 0.0>;

        if (filter > 8)
            filter = 0;

        llOwnerSay("Filter " + (string)filter);

        list results = llCastRay(start, end, [RC_REJECT_TYPES, filter, RC_MAX_HITS, 4]);

        integer hitNum = 0;
        // Check status code for error conditions
        integer status = llList2Integer(results, -1);
        if (status < 0)
        {
            llOwnerSay("Raycast error: " + (string)status);
            ++filter;
            return;
        }

        // Stride is 2 because we didn't request normals or link numbers
        while (hitNum < status)
        {
            key uuid = llList2Key(results, 2 * hitNum);
            string name = "Land";

            if (uuid != NULL_KEY)
                name = llKey2Name(uuid);

            llOwnerSay("Hit " + name + ".");
            ++hitNum;
        }

        ++filter;
    }
}
