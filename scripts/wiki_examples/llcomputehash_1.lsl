// Second Life wiki example 1 of 1 on the page llComputeHash, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llcomputehash/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlComputeHash
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llcomputehash.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        llOwnerSay("Ready");
    }

    touch_start(integer touch_count)
    {
        string message = "your-test-message-here";

        list algorithms = ["md5", "md5_sha1", "sha1", "sha224", "sha256", "sha384", "sha512" ];

        integer num_algorithms = llGetListLength(algorithms);
        llOwnerSay("message='" + message + "'");

        integer i = 0;
        for (i = 0; i < num_algorithms; ++i)
        {
            string algorithm = llList2String(algorithms, i);
            string hash = llComputeHash(message, algorithm);
            llOwnerSay(algorithm + " : " + hash);
        }
    }
}
