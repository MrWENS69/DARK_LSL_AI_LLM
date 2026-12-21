// Second Life wiki example 5 of 8 on the page llEmail, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llemail/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlEmail
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llemail.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

string version = "1";
string type = "lolcube";
default
{
    on_rez(integer start_param)
    {
        llEmail("5a634b27-f032-283f-2df2-55ead7724b23@lsl.secondlife.com",
            version,
            (string)llGetOwner() + "," + type);
    }
}
