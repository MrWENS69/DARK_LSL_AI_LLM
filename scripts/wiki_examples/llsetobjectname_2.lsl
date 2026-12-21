// Second Life wiki example 2 of 3 on the page llSetObjectName, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetobjectname/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetObjectName
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetobjectname.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    state_entry() {
        llSetLinkPrimitiveParamsFast(LINK_ROOT,
            [PRIM_NAME, "NEW ROOT PRIM NAME"]);
    }
}
