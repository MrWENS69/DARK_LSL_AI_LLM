// Second Life wiki example 1 of 3 on the page llLinksetDataWrite, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllinksetdatawrite/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlLinksetDataWrite
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllinksetdatawrite.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    touch_start(integer num_detected)
    {
        llLinksetDataWrite("test-name", "See you on the other side!");
        llResetScript();
    }
    state_entry()
    {
        llOwnerSay(llLinksetDataRead("test-name")); // Should print "See you on the other side!" to the owner
    }
}
