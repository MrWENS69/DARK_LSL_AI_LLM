// Second Life wiki example 1 of 2 on the page llRequestURL, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llrequesturl/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlRequestURL
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llrequesturl.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

string url;
key urlRequestId;

default
{
	state_entry()
	{
		urlRequestId = llRequestURL();
	}

	on_rez(integer start_param)
	{
		llResetScript();
	}

	changed(integer change)
	{
		if (change & (CHANGED_OWNER | CHANGED_INVENTORY))
		{
			llResetScript();
		}
		if (change & (CHANGED_REGION | CHANGED_REGION_START | CHANGED_TELEPORT))
		{
			urlRequestId = llRequestURL();
		}
	}

	http_request(key id, string method, string body)
	{
		if (id == urlRequestId)
		{
			if (method == URL_REQUEST_DENIED)
			{
				llOwnerSay("The following error occurred while attempting to get a free URL for this device:\n\n" + body);
			}
			else if (method == URL_REQUEST_GRANTED)
			{
				url = body;
				llLoadURL(llGetOwner(), "Click to visit my URL!", url);
			}
		}
	}
}
