// Second Life wiki example 1 of 2 on the page llJsonGetValue, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lljsongetvalue/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlJsonGetValue
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lljsongetvalue.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    state_entry() {
        // Example of a JSON string with a key called "key" and value "val"
        string json1 = "{\"key\":\"val\"}";
        llSay(0, llJsonGetValue(json1, ["key"])); // returns "val" in localchat

        string json2 = "{\"mansBestFriend\":\"dog\"}";
        llSay(0, llJsonGetValue(json2, ["mansBestFriend"])); // returns "dog" in localchat
    }
}
