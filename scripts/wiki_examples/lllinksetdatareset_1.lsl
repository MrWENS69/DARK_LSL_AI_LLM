// Second Life wiki example 1 of 1 on the page llLinksetDataReset, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllinksetdatareset/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlLinksetDataReset
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllinksetdatareset.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Removes all the keys in linksetdata without a saving throw.
// Warning: This will delete protected keys and is irreversible.
// -- Madi Melodious --

default
{
    state_entry()
    {
       llLinksetDataReset();
    }
}
