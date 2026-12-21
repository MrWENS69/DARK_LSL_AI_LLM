// Second Life wiki example 5 of 5 on the page llListFindStrided, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllistfindstrided/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlListFindStrided
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllistfindstrided.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Using stride to search like a database
list food_db = ["FIRSTNAME", "LASTNAME", "FAVORITE FOOD", "ALLERGIES",
                "Awesome", "Resident", "Apples", 0,
                "Charlie", "Kites", "Peanuts", "dogs",
                "Cool", "McLastname", "Burgers", "peanuts"];

default {
    state_entry() {
        list potential_allergen = ["peanuts"];
        integer any_allergies = llListFindStrided(food_db, potential_allergen, 4, -1, 4);
        if (any_allergies != -1) {
            llOwnerSay("Everyone can eat it");
        } else {
            list output = llList2List(food_db, any_allergies - 3, any_allergies - 2);
            llOwnerSay(llDumpList2String(output, " ") + " is allergic to it!");
        }
    }
}
