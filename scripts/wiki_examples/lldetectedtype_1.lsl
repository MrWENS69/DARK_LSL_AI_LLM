// Second Life wiki example 1 of 1 on the page llDetectedType, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lldetectedtype/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlDetectedType
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lldetectedtype.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    collision_start(integer vIntCollided) {
        integer vBitType;
        string vStrType;
        do {
            vBitType = llDetectedType(--vIntCollided);
            if (vBitType & AGENT_BY_LEGACY_NAME)
                vStrType = "avatar";
            else
                vStrType = "object";
            llOwnerSay("An " + vStrType + " named '" + llDetectedName(vIntCollided) + "' collided with me");
        }
        while (vIntCollided);
    }
}
