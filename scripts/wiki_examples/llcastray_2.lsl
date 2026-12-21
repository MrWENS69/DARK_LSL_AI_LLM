// Second Life wiki example 2 of 4 on the page llCastRay, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llcastray/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlCastRay
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llcastray.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

integer gTargetChan = -9934917;

default
{
    attach(key id)
    {
        if (id != NULL_KEY)
        {
            llRequestPermissions(id, PERMISSION_TAKE_CONTROLS | PERMISSION_TRACK_CAMERA);
        }
    }

    run_time_permissions(integer perm)
    {
        if (perm & PERMISSION_TAKE_CONTROLS | PERMISSION_TRACK_CAMERA)
        {
            llTakeControls(CONTROL_LBUTTON | CONTROL_ML_LBUTTON, TRUE, FALSE);
        }
    }

    control(key id, integer level, integer edge)
    {
        // User must be in mouselook to aim the weapon
        if (level & edge & CONTROL_LBUTTON)
        {
            llSay(0, "You must be in Mouselook to shoot. Type CTRL+M or press Esc and scroll mouse wheel forward.");
        }

        // User is in mouselook
        if (level & edge & CONTROL_ML_LBUTTON)
        {
            vector start = llGetCameraPos();
            // Detect only non-physical, non-phantom objects. Report root prim UUID.
            list results = llCastRay(start, start + <60.0, 0.0, 0.0> * llGetCameraRot(),
                [RC_REJECT_TYPES, RC_REJECT_PHYSICAL | RC_REJECT_AGENTS | RC_REJECT_LAND,
                 RC_DETECT_PHANTOM, FALSE,
                 RC_DATA_FLAGS, RC_GET_ROOT_KEY,
                 RC_MAX_HITS, 1]);

            llTriggerSound(llGetInventoryName(INVENTORY_SOUND, 0), 1.0);
            llSleep(0.03);

            key target = llList2Key(results, 0);
            // Tell target it has been hit
            llRegionSayTo(target, gTargetChan, "HIT");
        }
    }
}
