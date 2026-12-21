// Second Life wiki example 2 of 2 on the page llVecDist, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llvecdist/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlVecDist
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llvecdist.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

//To reset script on touch if the object has been rotated since the last script reset
float gTolerance = 0.05;  //This corresponds to about a 3 degree rotation
default
{
	state_entry()
	{
		llSetObjectDesc((string)llRot2Euler(llGetRot()));
	}

	touch_start(integer total_number)
	{
		if (llVecDist(llRot2Euler(llGetRot()), (vector)llGetObjectDesc()) > gTolerance)
		{
			llSay(0,"This object has rotated. Automatic reset engaged.");
			llResetScript();
		}
	}
}
