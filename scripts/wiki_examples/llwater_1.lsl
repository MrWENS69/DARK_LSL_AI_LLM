// Second Life wiki example 1 of 1 on the page llWater, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llwater/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlWater
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llwater.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Makes the object land on ground or on water
FindGroundOrWater()
{
    vector vTarget = llGetPos();
    vTarget.z = llGround( ZERO_VECTOR );
    float fWaterLevel = llWater( ZERO_VECTOR );
    if( vTarget.z < fWaterLevel )
        vTarget.z = fWaterLevel;
    llSetRegionPos(vTarget);
}

default
{
    touch_start(integer total_number)
    {
        FindGroundOrWater();
    }
}
