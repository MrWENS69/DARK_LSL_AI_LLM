// Second Life wiki example 2 of 3 on the page llLinksetDataWrite, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllinksetdatawrite/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlLinksetDataWrite
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllinksetdatawrite.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

key this_uuid;
string lsd_data;

default
{
    state_entry()
    {
        this_uuid = llGetKey(); // Save the current key into this_uuid for checking later
        lsd_data = "bar"; // Store the data locally so it can be rewritten if the datastore gets erased
        llLinksetDataWrite((string)llGetKey() + "-foo", lsd_data); // Write the data
    }
    on_rez(integer start_param)
    {
        if (llGetKey() != this_uuid)
        {
            // Prim UUID has changed!
            llLinksetDataWrite((string)llGetKey() + "-foo", llLinksetDataRead((string)this_uuid + "-foo"));
            llLinksetDataDelete((string)this_uuid + "-foo"); // Erase the original data to free up memory
            this_uuid = llGetKey(); // Update the UUID variable to the new UUID
        }
    }
    linkset_data(integer action, string name, string value)
    {
        if (action == LINKSETDATA_UPDATE || action == LINKSETDATA_DELETE)
        {
            if (name == (string)llGetKey() + "-foo")
            {
                lsd_data = value; // Save in case we need it later
            }
        }
        else if (action == LINKSETDATA_RESET)
        {
            // Linkset datastore has been reset!
            llLinksetDataWrite((string)llGetKey() + "-foo", lsd_data);
        }
    }
    changed(integer change)
    {
        if (change & CHANGED_LINK)
        {
            // Linkset has changed - rewrite data to be safe
            llLinksetDataWrite((string)llGetKey() + "-foo", lsd_data);
        }
    }
}
