import opened Powers = Std.Arithmetic.Power

method Power(a: int, n: int) returns (r: int)
  requires n >= 0
  ensures r == Pow(a, n)
{
  var b := a;
  var e := n;
  r := 1;
  while e > 0
    invariant r * Pow(b, e) == Pow(a, n)
    invariant e >= 0
    decreases e
  {
    LemmaPowMultiplies(b, 2, e / 2);
    if e % 2 == 1 {
      r := r*b;
    }
    e := e / 2;
    b := b*b;
  }
}
