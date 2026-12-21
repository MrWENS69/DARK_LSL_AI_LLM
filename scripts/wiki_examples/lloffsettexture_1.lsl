// Second Life wiki example 1 of 1 on the page llOffsetTexture, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lloffsettexture/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlOffsetTexture
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lloffsettexture.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

//Offsets the textures on 6 sides
float offset;
default
{
    state_entry()
    {
        integer i;

        for( i = 1; i < 7; i++ )
        {
            offset = offset + .1;
            llOffsetTexture( (float)offset, (float)offset, i);
        }
    }
}
