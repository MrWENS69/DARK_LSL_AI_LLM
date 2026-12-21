// Second Life wiki example 1 of 1 on the page llGiveInventory, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgiveinventory/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGiveInventory
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgiveinventory.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    touch_start(integer n) {
        //Gives this script to whoever touches the object.
        llGiveInventory(llDetectedKey(0), llGetScriptName());
    }
}
