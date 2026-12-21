// Second Life wiki example 1 of 2 on the page llDetectedPos, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lldetectedpos/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlDetectedPos
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lldetectedpos.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Get position and distance of toucher

default
{
    touch_start(integer total_number)
    {
	// get the position of the avatar touching this prim
	vector pos = llDetectedPos(0);
		
	// compute how far away they are
	float dist = llVecDist(pos, llGetPos() );
		
	llSay(0, "You are " + (string) dist + " metres from me, at coordinates " + (string) pos);
    }
}
