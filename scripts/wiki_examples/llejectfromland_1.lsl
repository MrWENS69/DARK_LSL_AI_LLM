// Second Life wiki example 1 of 1 on the page llEjectFromLand, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llejectfromland/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlEjectFromLand
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llejectfromland.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Eject system that responds to chat commands
// Usage: /1 eject shenan (will eject avatars whose names contain "shenan")

string msg;
string name;

default
{
    on_rez(integer n)
    {
        llResetScript();
    }

    state_entry()
    {
        llListen(1, "", llGetOwner(), "");
        llListen(0, "", llGetOwner(), "");
    }

    listen(integer n, string m, key k, string msg)
    {
        if (llGetSubString(msg, 0, 5) == "eject ")
        {
            name = llToLower(llStringTrim(llDeleteSubString(msg, 0, 5), STRING_TRIM));
            llSensor("", "", AGENT, 96, PI);
        }
    }

    sensor(integer n)
    {
        integer i = 0;
        for (;i<n;++i)
        {
            if (llOverMyLand(llDetectedKey(i)))
            {
                if (~llSubStringIndex(llToLower(llDetectedName(i)), name))
                {
                    llOwnerSay("ejecting " + llDetectedName(i));
                    llEjectFromLand(llDetectedKey(i));
                }
            }
        }
    }

    no_sensor()
    {
        llOwnerSay("Avatar not found.");
    }
}
