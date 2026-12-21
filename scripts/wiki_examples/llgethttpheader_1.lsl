// Second Life wiki example 1 of 1 on the page llGetHTTPHeader, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgethttpheader/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetHTTPHeader
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgethttpheader.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

key url_request;

default
{
    state_entry()
    {
        url_request = llRequestURL();
    }

    http_request(key id, string method, string body)
    {
        if (url_request == id)
        {
            // Reset the query ID
            url_request = "";

            if (method == URL_REQUEST_GRANTED)
            {
                llOwnerSay("URL: " + body);

                key owner = llGetOwner();
                vector ownerSize = llGetAgentSize(owner);

                if (ownerSize) // != ZERO_VECTOR
                    llLoadURL(owner, "I got a new URL!", body);
            }
            else if (method == URL_REQUEST_DENIED)
                llOwnerSay("Something went wrong, no url:\n" + body);
        }
        else
        {
            list headerList = ["x-script-url",
                            "x-path-info", "x-query-string",
                            "x-remote-ip", "user-agent"];

            integer index = -llGetListLength(headerList);
            do
            {
                string header = llList2String(headerList, index);
                llOwnerSay(header + ": " + llGetHTTPHeader(id, header));
            }
            while (++index);

            llOwnerSay("body:\n" + body);
            llHTTPResponse(id, 200, body);
        }
    }
}
