// Second Life wiki example 1 of 1 on the page llReplaceEnvironment, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llreplaceenvironment/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlReplaceEnvironment
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llreplaceenvironment.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Will set the entire region to the "Tropicalia" EEP from the Linden inventory when touched.
// It will set all the tracks to the same EEP with 24 hour day and a -8 hour Day Offset.
// The "Tropicalia" must be in the prims inventory with the script.
//
// Limited to Estate Managers or Region owners.
// Madi Perth - 4/17/2023

default
{
    touch_start(integer total_number)
    {
        llReplaceEnvironment(<-1, -1, -1>, "Tropicalia", -1, 86400, (86400-28800));
    }
}
