// Second Life wiki example 2 of 2 on the page llRequestInventoryData, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llrequestinventorydata/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlRequestInventoryData
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llrequestinventorydata.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

key requestid;

default
{
    state_entry()
    {
        // Complain if there are no landmarks
        if (llGetInventoryNumber(INVENTORY_LANDMARK) == 0)
        {
            llSay(0, "There are no landmarks in me. You need to put a landmark in me for me to work.");
        }
        else
        {
            // Set floating text according to the landmark name
            llSetText("Teleport to " + llGetInventoryName(INVENTORY_LANDMARK, 0), <1.0, 1.0, 1.0>, 1.0);
            // Request the landmark data
            requestid = llRequestInventoryData(llGetInventoryName(INVENTORY_LANDMARK, 0));
        }
    }

    dataserver(key id, string data)
    {
        if (id == requestid)
        {
            // Data will be in vector format
            rotation rot = ZERO_ROTATION / llGetRot();
            vector dest = (vector)data;
            vector offset = (dest - llGetPos()) * rot;
            llSitTarget(offset, rot);
        }
    }

    changed(integer change)
    {
        if (change & CHANGED_LINK)
        {
            // It was a link change
            llSleep(0.5); // llUnSit works better with this delay
            key user = llAvatarOnSitTarget();
            if (user)
            {
                // Somebody is sitting on me
                llUnSit(user); // Unsit them
            }
        }
        // When doing "ifs" on bitwise things, it's best to do them separate instead of using else..if,
        // in case you hit the one in a billion chance when the inventory and link changes are reported in the same event.
        if (change & CHANGED_INVENTORY)
        {
            // Reset on inventory change, so people don't have to manually reset when they add a new landmark
            llResetScript();
        }
    }

    on_rez(integer param)
    {
        llResetScript();
    }
}
