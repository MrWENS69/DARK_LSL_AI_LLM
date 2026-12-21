// Second Life wiki example 1 of 2 on the page llGetAttached, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetattached/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetAttached
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetattached.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    attach(key id)
    {
        if(id)//it's attached
        {
            if(llGetAttached() != ATTACH_LHAND)
            {
                llOwnerSay("Please attach me only to the left hand");
                llRequestPermissions(id, PERMISSION_ATTACH);
            }
        }
    }
    run_time_permissions(integer a)
    {
        if(a & PERMISSION_ATTACH)
            llDetachFromAvatar();
    }
}
