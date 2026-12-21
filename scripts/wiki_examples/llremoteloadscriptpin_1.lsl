// Second Life wiki example 1 of 4 on the page llRemoteLoadScriptPin, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llremoteloadscriptpin/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlRemoteLoadScriptPin
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llremoteloadscriptpin.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

//Copy a script to the second prim
integer PIN=1341134;

default {
    state_entry() {
        llRemoteLoadScriptPin( llGetLinkKey(2), "some script", PIN, TRUE, 0xBEEEEEEF );
    }
}
