// the type of <<< a, b >>> is the type of its last expression (issue #556)
// so this must not compile: a B cannot be assigned to an A reference
class A { int x; }
class B { int y; }

A a;
B b;

<<< a, b >>> @=> A @ alias;
