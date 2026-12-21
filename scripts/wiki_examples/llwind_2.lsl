// Second Life wiki example 2 of 2 on the page llWind, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llwind/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlWind
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llwind.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// wind interpretation as angle and speed
default
{
    state_entry()
    {
        vector windVector = llWind( ZERO_VECTOR);
        float windSpeed = llVecMag( windVector);
        float windDirection = llAtan2( windVector.y, windVector.x);
        integer compassWind = ( 450 - (integer)( RAD_TO_DEG*windDirection))%360;
        llOwnerSay( "\nWind direction: "+(string)compassWind+"°\nWind speed: "+(string)windSpeed+" m/S");
    }
}
