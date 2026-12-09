// a multi-expression gack <<< a, b, c >>> evaluates to its LAST
// expression, with the type of the LAST expression (issue #556)
// previously the static type was taken from the FIRST expression,
// and the values other than the last were left on the reg stack

// value and type come from the last expression
<<< 2, 1.5 >>> => float f;
<<< f >>>;
<<< 1.5, 2 >>> => int n;
<<< n >>>;
// implicit cast of the last value
<<< "s", 3 >>> => float g;
<<< g >>>;
// a larger last value
<<< 1, @(1,2,3) >>> => vec3 v;
<<< v >>>;

// object references: the type is the type of the last expression
class A { int x; }
class B { int y; }
// (null and string refs are used so the gack output is deterministic)
A a; 123 => a.x;
B @ nb;
<<< a.x, nb >>> @=> B @ bref;
<<< bref == null >>>;
<<< a.x, "last" >>> => string str;
<<< str >>>;

// the reg stack is left balanced (previously this printed 3, not 7)
fun int last() { return <<< 1, 2 >>>; }
5 + last() => int r;
<<< r >>>;

// gacks that are not first in an expression chain
1, <<< 2, 3 >>>, 4;
<<< 5 >>>, 6, 7;
