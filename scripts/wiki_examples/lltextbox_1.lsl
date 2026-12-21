// Second Life wiki example 1 of 2 on the page llTextBox, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lltextbox/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlTextBox
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lltextbox.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

integer  gListener;
default
{
    touch_start(integer total_number)
    {
        // See 'discussion' page for more comments on choosing a channel and possible left-open listener
        integer channel = -13572468;
        // "" saves byte-code over NULL_KEY
        gListener = llListen( channel, "", "", "");
        llTextBox(llDetectedKey(0), "Some info text for the top of the window...", channel);
    }
    listen(integer channel, string name, key id, string message)
    {
        llListenRemove(gListener);
        llSay(0, "You wrote: " + message);
    }
}
