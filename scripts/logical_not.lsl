// `!' binds tighter than &, |, == and != (LSL_Operators): `!x' is 0 or 1, so with a
// constant other than 0 and 1 the result no longer depends on x.

integer flags;

default
{
    touch_start(integer n)
    {
        integer perms = llGetPermissions();
        if (!llGetPermissions() & PERMISSION_TRIGGER_ANIMATION) flags = 1;   // $[E20028] always 0
        if (!perms & 4) flags = 2;                                        // $[E20028] always 0
        if (!perms | 2) flags = 3;                                        // $[E20028] always non-zero
        if (!perms == 2) flags = 4;                                       // $[E20028] always FALSE
        if (!perms != 2) flags = 5;                                       // $[E20028] always TRUE
        if (PERMISSION_DEBIT & !perms) flags = 6;                         // $[E20028] either side

        if (!(perms & PERMISSION_TRIGGER_ANIMATION)) flags = 7;           // fine: the intended test
        if ((!perms) & 4) flags = 8;                                      // fine: parentheses say it is meant
        if (!perms & 1) flags = 9;                                        // fine: that is !perms
        if (!perms & 3) flags = 9;                                        // fine: still !perms
        if (!perms == 0) flags = 10;                                      // fine: perms != 0
        if (!perms | (n == 1)) flags = 11;                                // fine: two booleans
    }
}
