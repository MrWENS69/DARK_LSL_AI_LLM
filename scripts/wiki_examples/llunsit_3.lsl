// Second Life wiki example 3 of 3 on the page llUnSit, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llunsit/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlUnSit
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llunsit.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

unsit_all_avatars()
{
    integer objectPrimCount = llGetObjectPrimCount(llGetKey());
    integer currentLinkNumber = llGetNumberOfPrims();

    for (; objectPrimCount < currentLinkNumber; --currentLinkNumber)
        llUnSit(llGetLinkKey(currentLinkNumber));
}

default
{
    touch_start(integer num_detected)
    {
        unsit_all_avatars();
    }
}
