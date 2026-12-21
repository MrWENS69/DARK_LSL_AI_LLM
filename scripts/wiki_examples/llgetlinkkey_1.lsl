// Second Life wiki example 1 of 1 on the page llGetLinkKey, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetlinkkey/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetLinkKey
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetlinkkey.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Return the name of a link num else the empty string.
string getLinkNumName(integer link)
{
    if (LINK_THIS == link) return "LINK_THIS";
    if (LINK_ALL_CHILDREN == link) return "LINK_ALL_CHILDREN";
    if (LINK_ALL_OTHERS == link) return "LINK_ALL_OTHERS";
    if (LINK_SET == link) return "LINK_SET";
    if (LINK_ROOT == link) return "LINK_ROOT";
    return "";
}

// Say the key of each linked prim.
default
{
    state_entry()
    {
        integer theLink = llGetLinkNumber();

        key theLinkKey = llGetKey();
        key owner = llGetOwner();
        key creator = llGetCreator();

        // Visit each link num.

        integer link;
        integer primmed = llGetNumberOfPrims();
        for (link = -5; link <= (primmed + 5); ++link)
        {
            key linkKey = llGetLinkKey(link);

            // Detail the key at the link num.

            string line = (string) linkKey; // large constant width

            if (linkKey == owner) line += " llGetOwner";
            if (linkKey == creator) line += " llGetCreator";
            if (linkKey == theLinkKey) line += " llGetKey";

            // Detail the link num.

            line += " @ " + (string) link;
            line += " " + getLinkNumName(link);
            if (link == theLink) line += " llGetLinkNumber";
            if (link == primmed) line += " llGetNumberOfPrims";

            // Say the detail if fun.

            if (linkKey != NULL_KEY)
            {
                llOwnerSay(line);
            }
        }

        // Always count the linked prims.

        llOwnerSay((string) primmed + " llGetNumberOfPrims");
        llOwnerSay("OK");
    }
}
