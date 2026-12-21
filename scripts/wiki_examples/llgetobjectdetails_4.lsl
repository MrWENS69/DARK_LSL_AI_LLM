// Second Life wiki example 4 of 5 on the page llGetObjectDetails, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetobjectdetails/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetObjectDetails
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetobjectdetails.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Object Script Time
default
{
    touch_start(integer num_detected)
    {
        llOwnerSay(llGetObjectName()+" Script Time: "+llList2String(llGetObjectDetails(llGetKey(), [OBJECT_SCRIPT_TIME]), 0));
    }
}
