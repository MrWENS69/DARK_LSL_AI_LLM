// Second Life wiki example 1 of 1 on the page llAgentInExperience, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llagentinexperience/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlAgentInExperience
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llagentinexperience.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

default
{
  touch_start(integer total_number)
  {
    if(llAgentInExperience(llDetectedKey(0)))
    {
      llOwnerSay(llDetectedName(0)+ " is in my experience");
    }
    else
    {
      llOwnerSay(llDetectedName(0)+ " is not in my experience");
    }
  }
}
