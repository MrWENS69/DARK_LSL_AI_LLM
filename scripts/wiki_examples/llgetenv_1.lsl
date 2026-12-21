// Second Life wiki example 1 of 1 on the page llGetEnv, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetenv/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetEnv
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetenv.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    touch_start(integer total_number)
    {
        string version = llGetEnv("sim_version");
        llOwnerSay("Region " + llGetRegionName() + " is running "
                   + llGetEnv("sim_channel") + " version " + version );

        list ver = llParseString2List(version, ["."], []);

        llOwnerSay("Build: " + llList2String(ver, 3));
        llOwnerSay("Build Date: " + llList2String(ver, 2) + "-" + llList2String(ver, 1) + "-20" + llList2String(ver, 0));
    }
}
