// Second Life wiki example 1 of 2 on the page llRequestInventoryData, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llrequestinventorydata/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlRequestInventoryData
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llrequestinventorydata.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

key vgKeyOwner;

default
{
  touch_start( integer vIntNull )
  {
    if (llDetectedKey( 0 ) == vgKeyOwner)
    {
      integer vIntLMcount = llGetInventoryNumber( INVENTORY_LANDMARK );
      // Make sure we have a landmark in inventory
      if (vIntLMcount)
      {
        llRequestInventoryData( llGetInventoryName( INVENTORY_LANDMARK, 0 ) );
      }
    }
  }

  dataserver( key vKeyNull, string vStrData )
  {
    // Because we don't know who touched us in this event, this
    // only works for the owner when called from the dataserver
    llMapDestination( llGetRegionName(), (vector)vStrData, ZERO_VECTOR );
  }

  on_rez( integer vIntNull )
  {
    llResetScript();
  }

  state_entry()
  {
    vgKeyOwner = llGetOwner();
  }
}
