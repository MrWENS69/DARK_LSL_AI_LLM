// Second Life wiki example 2 of 4 on the page llAttachToAvatarTemp, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llattachtoavatartemp/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlAttachToAvatarTemp
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llattachtoavatartemp.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// This example can demonstrate ownership transfer of an object on a temporary basis using llAttachToAvatarTemp()
// Whoever touches will be asked for permission to attach, and upon granting permission will have the item attach,
// but not appear in Inventory.
default
{
    touch_start(integer num_touches)
    {
        llRequestPermissions( llDetectedKey(0), PERMISSION_ATTACH );
    }

    run_time_permissions( integer vBitPermissions )
    {
        if( vBitPermissions & PERMISSION_ATTACH )
        {
            llAttachToAvatarTemp( ATTACH_LHAND );
        }
        else
        {
            llOwnerSay( "Permission to attach denied" );
        }
    }

    on_rez(integer rez)
    {
        if(!llGetAttached())
        { //reset the script if it's not attached.
            llResetScript();
        }
    }
}
