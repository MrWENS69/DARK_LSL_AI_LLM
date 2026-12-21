// Second Life wiki example 2 of 2 on the page llRezObject, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llrezobject/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlRezObject
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llrezobject.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

string object = "Object"; // Name of object in inventory
vector relativePosOffset = <2.0, 0.0, 1.0>; // "Forward" and a little "above" this prim
vector relativeVel = <1.0, 0.0, 0.0>; // Traveling in this prim's "forward" direction at 1m/s
rotation relativeRot = <0.707107, 0.0, 0.0, 0.707107>; // Rotated 90 degrees on the x-axis compared to this prim
integer startParam = 10;

default
{
    touch_start(integer a)
    {
        vector myPos = llGetPos();
        rotation myRot = llGetRot();

        vector rezPos = myPos + relativePosOffset * myRot;
        vector rezVel = relativeVel * myRot;
        rotation rezRot = relativeRot * myRot;

        llRezObject(object, rezPos, rezVel, rezRot, startParam);
    }
}
