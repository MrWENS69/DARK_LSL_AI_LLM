// Second Life wiki example 1 of 1 on the page llParcelMediaQuery, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llparcelmediaquery/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlParcelMediaQuery
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llparcelmediaquery.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

//-- quick function to tell you the URL of the Media the Parcel is set for
default {
  touch_start( integer vIntNull ) { //-- named null because we're ignoring it
    llSay( 0, "The Media URL is\n" + (string)llParcelMediaQuery( (list)PARCEL_MEDIA_COMMAND_URL ) );
  }
}
