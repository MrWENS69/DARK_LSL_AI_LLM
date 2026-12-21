// Second Life wiki example 1 of 2 on the page llXorBase64, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llxorbase64/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlXorBase64
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llxorbase64.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry(){

        // Use a HARD password ! with caps nocaps numbers and symbols !
        string pass = "P4s5Wo_rD";

        string data = "I am some ver important data.";

        // Encrypting the data:
        string crypt = llXorBase64(llStringToBase64(data), llStringToBase64(pass));

        // Say the mess you made to Owner
        llOwnerSay(crypt);

        // DeCrypting the data and say back to owner:
        llOwnerSay(llBase64ToString(llXorBase64(crypt, llStringToBase64(pass))));

    }

}
