// Second Life wiki example 1 of 1 on the page llStringLength, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llstringlength/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlStringLength
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llstringlength.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// assumptions:
//    object name: LSLWiki
//    script name: _lslwiki

default
{
    state_entry()
    {
        string HowLongAmI = "123";
        integer strlen = llStringLength(HowLongAmI);
        llOwnerSay( "'" + HowLongAmI + "' has " +(string) strlen + " characters.");
        // The owner of object LSLWiki will hear
        // LSLWiki: '123' has 3 characters.
    }
}
