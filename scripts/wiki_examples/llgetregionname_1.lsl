// Second Life wiki example 1 of 1 on the page llGetRegionName, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetregionname/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetRegionName
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetregionname.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Say what would be said by "Copy SLURL to clipboard" in the Map of the standard client

string wwGetSLUrl()
{
    string globe = "http://maps.secondlife.com/secondlife";
    string region = llGetRegionName();
    vector pos = llGetPos();
    string posx = (string)llRound(pos.x);
    string posy = (string)llRound(pos.y);
    string posz = (string)llRound(pos.z);
    return (globe + "/" + llEscapeURL(region) +"/" + posx + "/" + posy + "/" + posz);
}

default
{
    state_entry()
    {
        llOwnerSay( wwGetSLUrl() );
    }
}
