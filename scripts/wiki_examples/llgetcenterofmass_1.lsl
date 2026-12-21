// Second Life wiki example 1 of 1 on the page llGetCenterOfMass, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetcenterofmass/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetCenterOfMass
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetcenterofmass.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// This example script will not check for physical status
// you'll usually need it though to get a correct vector

default
{
    state_entry()
    {
        vector massCenter = llGetCenterOfMass();
        integer link = llGetLinkNumber();

        if (link == 0 || link == 1)
            llSay(PUBLIC_CHANNEL,
                "The center of the mass of the object is " + (string)massCenter);

        else if (1 < link)
            llSay(PUBLIC_CHANNEL,
                "The center of the mass of link no. " + (string)link + " is " + (string)massCenter);

        // This script was just a test, remove it again
        string thisScript = llGetScriptName();
        llRemoveInventory(thisScript);
    }
}
