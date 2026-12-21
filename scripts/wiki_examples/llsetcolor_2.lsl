// Second Life wiki example 2 of 2 on the page llSetColor, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetcolor/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetColor
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetcolor.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

integer face = -1;
vector color = <1.0, 1.0, 1.0>;

default
{
    touch_start(integer num)
    {
        if(~face)       //quick & dirty but efficient way of testing if face is not equal to -1
            llSetColor(color, face); //restore the color
        face = (face + 1) % llGetNumberOfSides(); //increment and keep the face number in range
        color = llGetColor(face); //save the face's color
        llSetColor(<0.5, 0.0, 0.0>, face );  //change the face's color
    }
}
