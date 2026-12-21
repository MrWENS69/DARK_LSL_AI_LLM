// Second Life wiki example 2 of 2 on the page llLinksetDataRead, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllinksetdataread/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlLinksetDataRead
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllinksetdataread.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    state_entry() {
        string value = llLinksetDataRead("someKey");
        if (value == "") {
            llSay(0, "Key not found or is empty");
        } else {
            llSay(0, "Found: " + value);
        }
    }
}
