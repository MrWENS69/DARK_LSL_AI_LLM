// Checks for -s: a call to one of your own functions in an operand of && / || is
// reported only when the function, directly or through the functions it calls,
// acts, writes a global, can raise a Math Error or changes state. A function that
// only reads and computes changes nothing by running: both operands always run anyway.

integer gCount;
float gRate = 2.0;
list gItems = ["a", "b"];

// --- only read and compute: never reported
integer is_integer(string data)
{
    return data != "" && (string)((integer)("1" + data)) == "1" + data;
}

integer has_item(string item)
{
    return llListFindList(gItems, [item]) != -1;        // reads a global
}

integer clamp_count(integer n)
{
    integer limit = 10;                                 // locals and parameters may be written
    if (n > limit) n = limit;
    limit += n;
    return n * gCount / 2;                              // non-zero literal divisor
}

integer factorial(integer n)
{
    if (n <= 1) return 1;
    return n * factorial(n - 1);                        // recursion adds nothing
}

integer even(integer n)
{
    if (n == 0) return TRUE;
    return odd(n - 1);
}

integer odd(integer n)
{
    if (n == 0) return FALSE;
    return even(n - 1);
}

integer calls_pure(string s)
{
    return is_integer(s) && has_item(s);
}

// --- act, write a global, can fail: reported
integer count_it()
{
    gCount++;
    return TRUE;
}

integer tell(string s)
{
    llOwnerSay(s);
    return TRUE;
}

integer ratio(integer a, integer b)
{
    return a / b;
}

float shrink(float f, float by)
{
    f /= by;
    return f * gRate;                                   // gRate is never written: a constant 2.0, never zero
}

integer calls_count()
{
    return clamp_count(3) + count_it();                 // through another user function
}

integer deep_a(integer n)
{
    if (n > 0) return deep_b(n - 1);
    return 0;
}

integer deep_b(integer n)
{
    if (n == 0) llOwnerSay("bottom");
    return deep_a(n);
}

integer hidden_in_and(integer n)
{
    return n > 0 && count_it();                         // $[E20024] reported here too, and it makes the function act
}

default
{
    state_entry()
    {
        string s = llGetObjectDesc();
        integer n = 3;

        if (s != "" && is_integer(s)) n = 1;                     // only computes: fine
        if (has_item(s) || n == 2) n = 1;                        // reads a global: fine
        if (n > 0 && clamp_count(n) > 1) n = 1;                  // writes only its locals: fine
        if (n > 0 && factorial(n) > 1) n = 1;                    // recursive, pure: fine
        if (n > 0 && even(n)) n = 1;                             // mutually recursive, pure: fine
        if (n > 0 && calls_pure(s)) n = 1;                       // calls pure functions only: fine
        if (n > 0 && is_integer((string)(n++))) n = 1;           // $[E20024] the argument increments

        if (n > 0 && count_it()) n = 2;                          // $[E20024] writes a global
        if (n > 0 && tell(s)) n = 2;                             // $[E20024] acts
        if (n > 0 && ratio(n, 0) > 1) n = 2;                     // $[E20024] can raise a Math Error
        if (n > 0 && shrink(1.0, 0.0) > 1.0) n = 2;              // $[E20024] can raise a Math Error (/=)
        if (n > 0 && calls_count()) n = 2;                       // $[E20024] through another function
        if (n > 0 && deep_a(n)) n = 2;                           // $[E20024] through mutual recursion
        if (n > 0 && hidden_in_and(n)) n = 2;                    // $[E20024] through a nested && operand
    }
}
