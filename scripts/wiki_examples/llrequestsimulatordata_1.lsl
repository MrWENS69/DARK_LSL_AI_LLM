// Second Life wiki example 1 of 1 on the page llRequestSimulatorData, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llrequestsimulatordata/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlRequestSimulatorData
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llrequestsimulatordata.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

key gRateingQuery = NULL_KEY;

show()
{
    llSetLinkAlpha(LINK_SET, 1.0, ALL_SIDES);
}

hide()
{
    llSetLinkAlpha(LINK_SET, 0.0, ALL_SIDES);
}

default
{
    on_rez(integer Setting)
    {
        llResetScript();
    }

    state_entry()
    {
        gRateingQuery = llRequestSimulatorData(llGetRegionName(), DATA_SIM_RATING);
    }

    changed(integer ItChanged)
    {
        if (ItChanged & CHANGED_OWNER)      llResetScript();
        if (ItChanged & CHANGED_REGION)     llResetScript();
    }

    dataserver(key query_id, string data)
    {
        if (query_id == gRateingQuery)
        {
            if (data == "MATURE" || data == "ADULT")
                show();
            else if (data == "UNKNOWN" || data == "PG")
                hide();
        }
    }
}
