// Second Life wiki example 3 of 3 on the page llRezAtRoot, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llrezatroot/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlRezAtRoot
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llrezatroot.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

/*
    NO COPY Rezzer Example by Daemonika Nightfire
    Always rez the first object at touch, removing it from the content,
    when the first one is removed, the next object automatically moves to the first position.

    Content example:
    object (no copy)
    object 1 (no copy)
    object 2 (no copy)
    object 3 (no copy)
    object 4 (no copy)
    ...

*/

vector relativePosOffset = <2.0, 0.0, 1.0>; // "Forward" and a little "above" this prim
vector relativeVel = <1.0, 0.0, 0.0>; // Traveling in this prim's "forward" direction at 1m/s
vector relativeRot = <90, 0, 0>; // Rotated 90 degrees on the x-axis compared to this prim
integer startParam = 10;

default
{
    touch_start(integer a)
    {
        if(llGetInventoryNumber(INVENTORY_OBJECT) > 0) // checks if at least 1 object is present
        {
            string object = llGetInventoryName(INVENTORY_OBJECT, 0); // name of the first object
            vector myPos = llGetPos();
            rotation myRot = llGetRot();

            vector rezPos = myPos + relativePosOffset * myRot;
            vector rezVel = relativeVel * myRot;
            rotation rezRot = llEuler2Rot(relativeRot * DEG_TO_RAD) * myRot;

            llRezAtRoot(object, rezPos, rezVel, rezRot, startParam);
        }
        else
        {
            llSay(0, "This rezzer is empty");
        }
    }
}
