// Checks for -e, per state: listens and repeating sensors are released on a state
// change (llListenRemove, llSensorRepeat pages), so their event must be in the state
// that makes the request.

integer gHandle;

start_scan()
{
    llSensorRepeat("", NULL_KEY, AGENT, 10.0, PI, 5.0);       // $[E20026] called from state scanning, no sensor event there
}

default
{
    state_entry()
    {
        gHandle = llListen(7, "", llGetOwner(), "");          // $[E20026] no listen event in default
        llSetTimerEvent(30.0);                                // the timer survives the state change: its event is in idle
        llRequestPermissions(llGetOwner(), PERMISSION_TAKE_CONTROLS);   // left out: a script may poll llGetPermissions
        llTakeControls(CONTROL_FWD, TRUE, TRUE);              // left out: taken to keep running in no-script areas
        llHTTPRequest("https://example.invalid/", [], "");    // left out: http_response reaches every script of the prim
    }

    touch_start(integer n)
    {
        state idle;
    }
}

state idle
{
    state_entry()
    {
        llListen(8, "", NULL_KEY, "");                        // fine: idle has a listen event
        llSensorRepeat("", NULL_KEY, AGENT, 10.0, PI, 5.0);   // fine: idle has no_sensor
    }

    listen(integer channel, string name, key id, string message)
    {
        state scanning;
    }

    no_sensor()
    {
    }

    timer()
    {
    }
}

state scanning
{
    state_entry()
    {
        start_scan();
    }
}
