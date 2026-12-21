// Second Life wiki example 2 of 2 on the page llGetObjectDesc, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetobjectdesc/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetObjectDesc
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetobjectdesc.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    state_entry() {
        //  PUBLIC_CHANNEL has the integer value 0
        llSay(PUBLIC_CHANNEL, "Rootprim's description: "
            + llList2String(llGetLinkPrimitiveParams(LINK_ROOT, [PRIM_DESC]), 0));
    }
}
