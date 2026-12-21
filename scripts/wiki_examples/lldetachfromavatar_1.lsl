// Second Life wiki example 1 of 1 on the page llDetachFromAvatar, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lldetachfromavatar/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlDetachFromAvatar
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lldetachfromavatar.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    attach(key AvatarKey)
    {
        // Give instructions for use and prevent item from being attached to avatar
        if(AvatarKey)
        {
            // Event is called on both attach and detach, but Key is only valid on attach
            llOwnerSay("We hope you will enjoy your purchase, but if you really want to use this item properly, you should: 1) drag it from your inventory to the ground 2) Right click on it and select \"open\" 3) copy its contents to inventory.");
            llRequestPermissions(AvatarKey, PERMISSION_ATTACH);
        }
    }
    run_time_permissions(integer perm)
    {
        if(perm & PERMISSION_ATTACH)
        {
            llDetachFromAvatar();
        }
    }
}
