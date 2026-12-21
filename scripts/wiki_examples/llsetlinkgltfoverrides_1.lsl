// Second Life wiki example 1 of 1 on the page llSetLinkGLTFOverrides, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llsetlinkgltfoverrides/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlSetLinkGLTFOverrides
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llsetlinkgltfoverrides.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

integer toggle;
default
{
    touch_start(integer num_detected)
    {
        toggle=!toggle;
        llSetLinkGLTFOverrides( LINK_THIS, 0, [
            OVERRIDE_GLTF_BASE_ALPHA_MODE, PRIM_GLTF_ALPHA_MODE_BLEND,
            OVERRIDE_GLTF_BASE_ALPHA, toggle]);
    }
}
