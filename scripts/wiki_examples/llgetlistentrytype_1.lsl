// Second Life wiki example 1 of 3 on the page llGetListEntryType, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llgetlistentrytype/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlGetListEntryType
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llgetlistentrytype.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

string get_list_entry_type_info(integer inputInteger)
{
    if (inputInteger == TYPE_INTEGER)
        return "integer";

    else if (inputInteger == TYPE_FLOAT)
        return "float";

    else if (inputInteger == TYPE_STRING)
        return "string";

    else if (inputInteger == TYPE_KEY)
        return "key";

    else if (inputInteger == TYPE_VECTOR)
        return "vector";

    else if (inputInteger == TYPE_ROTATION)
        return "rotation";

    return "<!-- invalid type -->";
}

default
{
    touch_start(integer num_detected)
    {
        list listOfStuff = [
            <1.0, 2.0, 3.0, 4.0>,
            <1.0, 2.0, 3.0>,
            llGetKey(),
            "some random text",
            382.4,
            1];

        integer index = ~llGetListLength(listOfStuff);

        // start with -length and end with -1
        while (++index)
        {
            integer type = llGetListEntryType(listOfStuff, index);
            string entry2string = llList2String(listOfStuff, index);

            llSay(0, "'" + entry2string + "' has the list-entry-type: '" + get_list_entry_type_info(type) + "'");
        }
    }
}
