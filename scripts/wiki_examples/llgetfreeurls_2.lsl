// Second Life wiki example 2 of 2 on the page llGetFreeURLs, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetfreeurls/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetFreeURLs
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetfreeurls.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
    state_entry()
    {
        llRequestURL();
    }

    http_request(key request_id, string method, string body)
    {
        if (method == URL_REQUEST_DENIED)
        {
            llSetText("No free URLs!", <1.0, 0.0, 0.0>, 1.0);
        }
        else if (method == URL_REQUEST_GRANTED)
        {
            llSetText((string)llGetFreeURLs() + " URLs left\n" + body, <1.0, 1.0, 1.0>, 1.0);
            llRequestURL();
        }
        else if (method == "GET")
        {
            llHTTPResponse(request_id, 200, "Hello there!");
        }
    }
}
