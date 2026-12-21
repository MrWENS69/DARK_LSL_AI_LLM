// Second Life wiki example 1 of 1 on the page llGetAgentLanguage, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetagentlanguage/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetAgentLanguage
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetagentlanguage.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default {
    touch_start(integer num_detected) {
        //-- loop through all detected touches
        for (num_detected -= 1; num_detected > -1; num_detected -= 1) {
            key agent = llDetectedKey(num_detected);
            string name = llGetDisplayName(agent);
            string language = llGetAgentLanguage(agent);

            if (("" == name) || ("???" == name))
                name = llDetectedName(num_detected);

            //-- PUBLIC_CHANNEL is 0
            if (language == "es") {
                llSay(PUBLIC_CHANNEL, "¡Hola, " + name + "!");
            } else if (language == "fr") {
                llSay(PUBLIC_CHANNEL, "Salut, " + name + " !");
            } else if (language == "ja") {
                llSay(PUBLIC_CHANNEL, "やあ、　" + name + "！");
            } else if (language == "de") {
                llSay(PUBLIC_CHANNEL, "Hallo, " + name + "!");
            } else if (language == "en") { //-- returned by some TPVs
                llSay(PUBLIC_CHANNEL, "Hello, " + name + "!");
            } else if (language == "pt") {
                llSay(PUBLIC_CHANNEL, "Olá!, " + name + "!");
            } else if (language == "ko") {
                llSay(PUBLIC_CHANNEL, "안녕하세요, " + name + "!");
            } else if (language == "zh") {
                llSay(PUBLIC_CHANNEL, "你好啊， " + name + "！");
            } else { //-- Default to 'en-us' if language is unrecognized / not provided.
                llSay(PUBLIC_CHANNEL, "Hi there, " + name + "!");
            }
        }
    }
}
