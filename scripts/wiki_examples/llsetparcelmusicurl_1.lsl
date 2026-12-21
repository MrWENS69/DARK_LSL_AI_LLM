// Second Life wiki example 1 of 1 on the page llSetParcelMusicURL, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetparcelmusicurl/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetParcelMusicURL
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetparcelmusicurl.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// This script changes the music URL based on time of day.

integer night = FALSE;
string nighturl = "http://205.188.215.228:8006";
string dayurl = "http://208.122.59.30:7156";

default
{
    state_entry()
    {
        llSetTimerEvent(10);
    }

    timer()
    {
        vector pos = llGetSunDirection();

        if ((pos.z < -.75) != night)
        {
            night = !night;
            if (night)
            {
                llSetParcelMusicURL(nighturl);
            }
            else
            {
                llSetParcelMusicURL(dayurl);
            }
        }
    }
}
