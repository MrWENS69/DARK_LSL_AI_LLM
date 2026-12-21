// Second Life wiki example 2 of 8 on the page llSubStringIndex, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsubstringindex/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSubStringIndex
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsubstringindex.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        llSensorRepeat("", NULL_KEY, AGENT_BY_LEGACY_NAME, PI, 96.0, 20);
    }

    sensor(integer num_detected)
    {
        // Loop through all the sensor data and match against " Linden",
        // this causes it to match with any last name of Linden (since there can't be spaces before the firstname)
        // Alternatively you could match a firstname with "FirstName " or anything else

        integer index;
        do
        {
            key avatarKey = llDetectedKey(index);
            string avatarLegacyName = llDetectedName(index);

            // watch out for the bitwise-NOT (~)
            // the next line translates to if (indexOfSearchedStringInOtherString != -1)
            integer isReallyALinden = ~llSubStringIndex(avatarLegacyName, " Linden");

            if (isReallyALinden)
                llInstantMessage(avatarKey, "Hello, I see you!");
        }
        while (++index < num_detected);
    }
}
