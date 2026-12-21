// Second Life wiki example 1 of 1 on the page llGetAttachedList, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetattachedlist/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetAttachedList
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetattachedlist.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Touch to list all attachments
default
{
    touch_start(integer total_number)
    {
        list AttachedNames;
        list AttachedUUIDs = llGetAttachedList(llDetectedKey(0));
        integer i;
        while (i < llGetListLength(AttachedUUIDs) )
        {
            list temp = llGetObjectDetails(llList2Key(AttachedUUIDs,i),[OBJECT_NAME]);
            AttachedNames += [llList2String(temp,0)];
            ++i;
        }
        llSay(PUBLIC_CHANNEL,"\n" + llDumpList2String(AttachedNames,"\n"));
    }
}
