// Second Life wiki example 1 of 1 on the page llGetExperienceDetails, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetexperiencedetails/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetExperienceDetails
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetexperiencedetails.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    touch_start(integer total_number) {
        key xp = "9170c22b-f445-ea5d-89fa-0f2f1e144f04";
        llOwnerSay(llDumpList2String(llGetExperienceDetails(xp), "\n"));
        // Prints:
        // Linden Realms
        // id
        // status msg

        llOwnerSay(llDumpList2String(llGetExperienceDetails(NULL_KEY), "\n"));
        // Print nothing if not associated with an experience or info about the associated experience
    }
}
