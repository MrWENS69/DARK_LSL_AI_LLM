// Second Life wiki example 1 of 12 on the page llSetText, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsettext/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetText
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsettext.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        vector COLOR_GREEN = <0.0, 1.0, 0.0>;
        float  OPAQUE      = 1.0;

        // prim's name (not necessarily object's)
        llSetText(llGetObjectName(), COLOR_GREEN, OPAQUE);

        // delete the script as we only needed it to change the floating text property
        llRemoveInventory(llGetScriptName());
    }
}
