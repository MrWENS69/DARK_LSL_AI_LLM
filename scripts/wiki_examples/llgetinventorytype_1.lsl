// Second Life wiki example 1 of 2 on the page llGetInventoryType, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetinventorytype/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetInventoryType
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetinventorytype.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

string get_type_info(integer inputInteger)
{
    if (inputInteger == INVENTORY_TEXTURE)
        return "INVENTORY_TEXTURE";

    else if (inputInteger == INVENTORY_SOUND)
        return "INVENTORY_SOUND";

    else if (inputInteger == INVENTORY_LANDMARK)
        return "INVENTORY_LANDMARK";

    else if (inputInteger == INVENTORY_CLOTHING)
        return "INVENTORY_CLOTHING";

    else if (inputInteger == INVENTORY_OBJECT)
        return "INVENTORY_OBJECT";

    else if (inputInteger == INVENTORY_NOTECARD)
        return "INVENTORY_NOTECARD";

    else if (inputInteger == INVENTORY_SCRIPT)
        return "INVENTORY_SCRIPT";

    else if (inputInteger == INVENTORY_BODYPART)
        return "INVENTORY_BODYPART";

    else if (inputInteger == INVENTORY_ANIMATION)
        return "INVENTORY_ANIMATION";

    else if (inputInteger == INVENTORY_GESTURE)
        return "INVENTORY_GESTURE";

    else if (inputInteger == INVENTORY_SETTING)
        return "INVENTORY_SETTING";

    else
        return "inventory type unknown";
}

default
{
    touch_start(integer num_detected)
    {
        integer totalItems = llGetInventoryNumber(INVENTORY_ALL);

        integer index;
        while (index < totalItems)
        {
            string itemName = llGetInventoryName(INVENTORY_ALL, index);
            integer type = llGetInventoryType(itemName);

            // PUBLIC_CHANNEL has the integer value 0
            llSay(PUBLIC_CHANNEL,
                "'" + itemName + "' (" + get_type_info(type) + ")");

            ++index;
        }
    }
}
