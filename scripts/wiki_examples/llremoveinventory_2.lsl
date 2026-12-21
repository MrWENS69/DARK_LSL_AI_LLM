// Second Life wiki example 2 of 2 on the page llRemoveInventory, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llremoveinventory/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlRemoveInventory
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llremoveinventory.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

delete_all_other_contents()
{
    string thisScript = llGetScriptName();
    string inventoryItemName;

    integer index = llGetInventoryNumber(INVENTORY_ALL);
    while (index)
    {
        --index;        // (faster than index--;)

        inventoryItemName = llGetInventoryName(INVENTORY_ALL, index);

        if (inventoryItemName != thisScript)
            llRemoveInventory(inventoryItemName);
    }
}

default
{
    state_entry()
    {
        delete_all_other_contents();
    }
}
