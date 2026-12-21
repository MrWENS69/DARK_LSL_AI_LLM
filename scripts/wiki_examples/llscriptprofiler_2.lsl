// Second Life wiki example 2 of 2 on the page llScriptProfiler, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/llscriptprofiler/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlScriptProfiler
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/llscriptprofiler.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

workerMethod()
{
    float mathNumber = 3 * PI + 3 * llSin( PI );
    llSetText( "Answer: " + (string)mathNumber, <1, 0, 0>, 1.0 );
}

default
{
    state_entry()
    {
        llSetMemoryLimit( 5000 ); // set the memory limit

        // call up the profiler, execute a method, stop profiler
        llScriptProfiler( PROFILE_SCRIPT_MEMORY );
        workerMethod();
        llScriptProfiler( PROFILE_NONE );

        // display memory usage...
        llSay(0, "Memory used: " + (string)llGetSPMaxMemory() + " bytes, total memory: " +
            (string)llGetMemoryLimit() + " bytes." );
    }
}

// Output: Memory used: 4968 bytes, total memory: 5000 bytes.
