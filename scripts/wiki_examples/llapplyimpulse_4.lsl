// Second Life wiki example 4 of 4 on the page llApplyImpulse, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llapplyimpulse/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlApplyImpulse
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llapplyimpulse.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

// Demonstrates that:
// - The parameter is momentum, not force
// - Initial velocity * mass = momentum when no other forces act
// - Momentum is capped at 20,000
// - Velocity is capped around 200 m/s (so momentum reflects this)

integer tid;
vector initPos;
vector Impulse;
default
{
    state_entry()
    {
        llSetPhysicsMaterial(GRAVITY_MULTIPLIER,0,0,0,0);
        llSetStatus(STATUS_PHANTOM, TRUE);
        llSetStatus(STATUS_PHYSICS, TRUE);
    }

    touch_end(integer n)
    {
        tid=llTarget(initPos=llGetPos(),30);
        llSetStatus(STATUS_PHYSICS, TRUE);
        Impulse = llGetMass()*<0,0,25>;
        llOwnerSay(llList2Json(JSON_ARRAY, [ "Setup a Momentum=", Impulse  ]));
        llApplyImpulse( Impulse , FALSE);
    }
    moving_start()
    {
        llOwnerSay(llList2Json(JSON_ARRAY, [ "Velocity= ", llGetVel(), "Force=",llGetMass()*llGetAccel(), "Momentum=", llGetVel()*llGetMass()]));
    }
    not_at_target()
    {
        llSetTimerEvent(0.0);
        llTargetRemove(tid);
        llSetStatus(STATUS_PHYSICS, FALSE);
        llSetRegionPos(initPos);
    }
}

// Example output from light object:
//  ["Setup a Momentum=","<0.000000, 0.000000, 183.181381>"]
//  ["Velocity=","<0.000000, 0.000000, 25.000002>","Force=","<0.000000, 0.000000, -0.171902>","Momentum=","<0.000000, 0.000000, 183.181396>"]

// Example output from heavy object (momentum capped at 20000):
//  ["Setup a Momentum=","<0.000000, 0.000000, 28244.332031>"]
//  ["Velocity=","<0.000000, 0.000000, 17.702671>","Force=","<0.000000, 0.000000, -28.363781>","Momentum=","<0.000000, 0.000000, 20000.005859>"]
