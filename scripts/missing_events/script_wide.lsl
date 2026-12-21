// Checks for -e, script-wide: a timer, a sensor sweep, a URL or a target outlives a
// state change, so one state with the event is enough; here no state has any.

default
{
    state_entry()
    {
        llSetTimerEvent(0.0);                                 // fine: stops the timer, asks for no event
        llSetTimerEvent(5.0);                                 // $[E20027] no timer event in any state
        llSensor("", NULL_KEY, AGENT, 10.0, PI);              // $[E20027] no sensor or no_sensor event
        llRequestURL();                                       // $[E20027] no http_request event
        llTarget(llGetPos(), 1.0);                            // $[E20027] no at_target or not_at_target event
        llRotTarget(ZERO_ROTATION, 0.1);                      // $[E20027] no at_rot_target or not_at_rot_target event
    }

    touch_start(integer n)
    {
        state other;
    }
}

state other
{
    state_entry()
    {
        llSetTimerEvent(5.0);                                 // reported once per script, at the first call
    }
}
