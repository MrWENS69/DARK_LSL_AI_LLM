// Second Life wiki example 1 of 1 on the page llBreakLink, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llbreaklink/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlBreakLink
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llbreaklink.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

//-- requests permission to change links, then breaks the link
//-- between the prim and the rest of the object, on touch.
default
{
    touch_start(integer vIntTouched)
    {
        llRequestPermissions(llGetOwner(), PERMISSION_CHANGE_LINKS);
    }

    run_time_permissions(integer perm)
    {
        if (perm & PERMISSION_CHANGE_LINKS)
        {
            llBreakLink(llGetLinkNumber());
        }
    }
}
