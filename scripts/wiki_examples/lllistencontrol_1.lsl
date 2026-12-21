// Second Life wiki example 1 of 1 on the page llListenControl, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllistencontrol/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlListenControl
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllistencontrol.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

integer handle;
integer toggle;

default {
    state_entry() {
        handle = llListen(5, "", NULL_KEY, "");    // Establish a listener to listen to anything on channel 5
        llListenControl(handle, FALSE);            // ... but make the listener inactive for now
        llSetText("not listening", <0.0,0.0,0.0>, 1.0);
    }

    touch_start(integer total_number) {
        toggle = !toggle;
        llListenControl(handle, toggle);           // Make the listener active or inactive as required

        if(toggle) {
            llSay(0, "now listening on channel 5");
            llSetText("listening on ch 5", <1.0,0.0,0.0>, 1.0);
        }
        else {
            llSay(0, "not listening any more");
            llSetText("not listening", <0.0,0.0,0.0>, 1.0);
        }
    }

    listen(integer channel, string name, key id, string message) {
        llSay(0, name + " just said " + message);
    }
}
