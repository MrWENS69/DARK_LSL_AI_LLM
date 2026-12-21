// Second Life wiki example 1 of 1 on the page llHTTPRequest, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llhttprequest/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlHTTPRequest
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llhttprequest.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

key http_request_id;

default
{
    state_entry()
    {
        http_request_id = llHTTPRequest("url", [], "");
    }

    http_response(key request_id, integer status, list metadata, string body)
    {
        if (request_id != http_request_id) return;// exit if unknown

        vector COLOR_BLUE = <0.0, 0.0, 1.0>;
        float  OPAQUE     = 1.0;

        llSetText(body, COLOR_BLUE, OPAQUE);
    }
}
