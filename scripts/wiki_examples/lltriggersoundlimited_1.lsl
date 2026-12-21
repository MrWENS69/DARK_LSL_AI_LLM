// Second Life wiki example 1 of 2 on the page llTriggerSoundLimited, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lltriggersoundlimited/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlTriggerSoundLimited
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lltriggersoundlimited.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

/*
    Single Prim llTriggerSoundLimited Helper by Daemonika Nightfire.

    Just use this script in a single prim and make the prim as big as your room.
    If you then click on the prim, the sound will only be triggered inside and you will get a message with a finished LSL code.
    You can simply copy this code to the clipboard and use it in your actual script.

    Important:
    You cannot rotate the prim, the code needs global coordinates.
*/

string sound = "c704dbd8-53b1-246d-e197-b486e92da45b"; // use here your own sound uuid

////////// nothing to do below this line \\\\\\\\\\
default
{
    state_entry()
    {
        llSetStatus(STATUS_PHANTOM, TRUE);
        llSetRot(ZERO_ROTATION);
    }

    touch_start(integer total_number)
    {
        llSetRot(ZERO_ROTATION);
        vector my_pos = llGetPos();
        vector my_scale = llGetScale();

        float _X = my_scale.x/2;
        float _Y = my_scale.y/2;
        float _Z = my_scale.z/2;

        vector bottom_south_west = <my_pos.x - _X, my_pos.y - _Y, my_pos.z - _Z>;
        vector top_north_east    = <my_pos.x + _X, my_pos.y + _Y, my_pos.z + _Z>;

        llTriggerSoundLimited(sound, 1.0, top_north_east, bottom_south_west);

        llOwnerSay("\nllTriggerSoundLimited(\"" + sound + "\", 1.0, " + (string)top_north_east + ", " + (string)bottom_south_west + ");");
    }

    on_rez(integer Dae)
    {
        llResetScript();
    }
}
