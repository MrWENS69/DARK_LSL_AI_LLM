// Second Life wiki example 1 of 3 on the page llGetInventoryNumber, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetinventorynumber/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetInventoryNumber
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetinventorynumber.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

integer items_contained;

CountItems()
{
  items_contained = llGetInventoryNumber( INVENTORY_ALL );
  --items_contained; //minus 1, the script itself isn't counted
}

SayCount()
{
  llOwnerSay( "This prim contains " + (string)items_contained + " items." );
}

default
{
  state_entry()
  {
    CountItems();
    SayCount();
  }

  touch_start(integer total_number)
  {
    CountItems();
    SayCount();
  }
}
