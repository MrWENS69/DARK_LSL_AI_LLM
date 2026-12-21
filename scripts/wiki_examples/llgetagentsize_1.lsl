// Second Life wiki example 1 of 3 on the page llGetAgentSize, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetagentsize/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetAgentSize
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetagentsize.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// A simple script that makes a box hover above the owner's head.
default
{
    state_entry()
    {
        key    owner = llGetOwner();
        vector pos   = llList2Vector(llGetObjectDetails(owner, [OBJECT_POS]), 0);
        vector agent = llGetAgentSize(owner);

    //  "pos" needs to be adjusted so it appears above the owner.
        pos.z += 0.5 + agent.z / 2;

    //  makes sure it found the owner, a zero vector evaluates as false
        if(agent)
            llSetPos(pos);
    }

    touch_start(integer num)
    {
        llResetScript();
    }
}
