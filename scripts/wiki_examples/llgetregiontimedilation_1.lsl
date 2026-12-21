// Second Life wiki example 1 of 1 on the page llGetRegionTimeDilation, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetregiontimedilation/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetRegionTimeDilation
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetregiontimedilation.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// The beginnings of a region-info script.
string region;
string sim;

default
{
    state_entry()
    {
        llSetTimerEvent(1.0);
    }
    timer()
    {
        string here = llGetRegionName();
        if(region != here)
        {
            sim = llGetSimulatorHostname();
            region = here;
        }
        llSetText(
                "   REGION NAME : " + region +
              "\n  SIM HOSTNAME : " + sim +
              "\n TIME DILATION : " + (string)llGetRegionTimeDilation() +
              "\n    REGION FPS : " + (string)llGetRegionFPS(),
            <0,1,0>, 1.0);
    }
}
