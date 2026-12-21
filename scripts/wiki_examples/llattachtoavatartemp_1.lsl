// Second Life wiki example 1 of 4 on the page llAttachToAvatarTemp, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llattachtoavatartemp/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlAttachToAvatarTemp
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llattachtoavatartemp.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Rez object on ground, drop in this script, it will request permissions to attach,
// and then attach to the left hand if permission is granted. If permission is denied,
// then the script complains.
default
{
    state_entry()
    {
        llRequestPermissions( llGetOwner(), PERMISSION_ATTACH );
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

    attach(key AvatarKey)
    {
        if(AvatarKey)
        {//event is called on both attach and detach, but Key is only valid on attach
            integer test = llGetAttached();
            if (test) {
                llOwnerSay( "The object is attached" );
            } else {
                llOwnerSay( "The object is not attached");
            }
        }
    }
}
