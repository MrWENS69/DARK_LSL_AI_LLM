// Second Life wiki example 2 of 6 on the page llListSortStrided, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lllistsortstrided/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlListSortStrided
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lllistsortstrided.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

list score_board = ["Awesome", "Resident", 200,
                    "Star", "Marxman", 999,
                    "Happy2", "Survive", 1];

default {
    state_entry() {
        // Sort by first names (stride_index = 0)
        list by_first = llListSortStrided(score_board, 3, 0, TRUE);

        // Sort by last names (stride_index = 1)
        list by_last = llListSortStrided(score_board, 3, 1, TRUE);

        // Sort by score (stride_index = 2)
        list by_score = llListSortStrided(score_board, 3, 2, TRUE);
    }
}
