// Transcription of OptML_hw1.pdf with natural, editable document flow.
// Compile: typst compile OptML_hw1.typ
// No external packages or assets are required.

#set document(title: "Homework 1")
#set page(paper: "a4", numbering: "1")
#set text(font: "New Computer Modern", size: 11pt, lang: "en")
#set par(justify: true, leading: 0.65em)
#set heading(numbering: none)
#set enum(numbering: "(a)", spacing: 0.65em)
#show heading: set text(size: 11pt)
#show heading: set block(above: 1.3em, below: 0.7em)
#show math.equation: set text(font: "New Computer Modern Math")

#let bv(s) = math.bold(math.upright(s))
#let dist = math.op("dist")

#let int(s) = $#s^circle.small$
#let cl(s) = $overline(#s)$
#let bound(s) = $cl(#s) without int(#s)$

#align(center)[
  #text(size: 20pt)[Homework 1]

  李鹏达 51295902062
]

#v(2em)

= Problem 1.

Judge the properties of the following sets (openness, closeness, boundedness,
compactness) and give their interiors, closures, and boundaries:

(a) $cal(C)_1 = emptyset$.

- $cal(C)_1$ is open, since it contains no points, and thus the condition for openness is trivially satisfied.
- $cal(C)_1$ is closed, since its complement $RR^n$ is open.
- $cal(C)_1$ is bounded. We can take $r = 1$, then $forall bv(x) in cal(C)_1, ||bv(x)||_2 < r$.
- $cal(C)_1$ is compact, since it is closed and bounded.
- interior $int(cal(C)_1) = emptyset$.
- closure $cl(cal(C)_1) = RR^n without int((RR^n without emptyset)) = RR^n without RR^n = emptyset$.
- boundary $cl(cal(C)_1) without int(cal(C)_1) = emptyset$

(b) $cal(C)_2 = RR^n$.

#let c2 = $cal(C)_2$
- $c2$ is open, since every ball centered at a point in $c2$ is contained in $c2$.
- $c2$ is closed, since its complement $emptyset$ is open.
- $c2$ is not bounded. For any $r > 0$, we can take $bv(x) = (r+1,0,dots,0)^top in c2$, then $||bv(x)||_2 = r+1 > r$.
- $c2$ is not compact, since it is not bounded.
- interior $int(c2) = RR^n$.
- closure $cl(c2) = RR^n without int((RR^n without RR^n)) = RR^n$.
- boundary $bound(c2) = emptyset$

(c) $cal(C)_3 = {(x, y)^top | x >= 0, y > 0}$.

#let c3 = $cal(C)_3$
- $c3$ is not open, since every ball centered at $(0,1)^top in c3$ contains points with $x < 0$.
- $c3$ is not closed, since its complement $c3^upright(c) = {(x,y)^top | x < 0 or y <= 0}$ is not open. The point $(1,0)^top$ is in $c3^upright(c)$, but every ball centered there contains points in $c3$. Thus $c3^upright(c)$ is not open.
- $c3$ is not bounded. For any $r > 0$, we can take $bv(x) = (r+1,1)^top in c3$, then $||bv(x)||_2 > r$.
- $c3$ is not compact, since it is not bounded.
- interior $int(c3) = {(x,y)^top | x > 0, y > 0}$.
- closure $cl(c3) = {(x,y)^top | x >= 0, y >= 0}$.
- boundary $bound(c3) = {(0,y)^top | y >= 0} union {(x,0)^top | x >= 0}$

(d) $cal(C)_4 = {k | k in ZZ}$.

#let c4 = $cal(C)_4$
- $c4$ is not open, since every ball centered at an integer contains nonintegers.
- $c4$ is closed, since its complement $c4^upright(c) = {k | k in.not ZZ}$ is open. For any point in $c4^upright(c)$, we can find a ball only contains nonintegers.
- $c4$ is not bounded. For any $r > 0$, we can take an integer $k > r$, then $||k||_2 = abs(k) > r$.
- $c4$ is not compact, since it is not bounded.
- interior $int(c4) = emptyset$.
- closure $cl(c4) = ZZ$.
- boundary $bound(c4) = ZZ$

(e) $cal(C)_5 = {k^(-1) | k in ZZ}$.

#let c5 = $cal(C)_5$
- $c5$ is not open, since every ball centered at a point in $c5$ contains irrational numbers, which are not in $c5$.
- $c5$ is not closed. $0$ is in $c5^upright(c)$, but every ball centered at $0$ contains points in $c5$. Thus $c5^upright(c)$ is not open, $c5$ is not closed.
- $c5$ is bounded. We can take $r = 2$, then $forall bv(x) in c5, ||bv(x)||_2 <= 1 < r$.
- $c5$ is not compact, since it is not closed.
- interior $int(c5) = emptyset$.
- closure $cl(c5) = c5 union {0}$.
- boundary $bound(c5) = c5 union {0}$

#pagebreak()

= Problem 2.

For each of the following sequence, determine the rate of convergence and the
rate constant:

#let err(body) = text(fill: rgb("#d00000"), body)

+ $x_k = 1 + 5 times 10^(-2k)$.

  $ x^* = 1, quad z_k = norm(x_k - x^*) = 5 times 10^(-2k). $
  $ lim_(k -> infinity) z_(k+1)/z_k
    = lim_(k -> infinity) (5 times 10^(-2(k+1)))/(5 times 10^(-2k))
    = 10^(-2). $
  Rate of convergence $p = 1$, rate constant $C = 10^(-2)$.

+ $x_k = 2^(-2^k)$.

  $ x^* = 0, quad z_k = norm(x_k - x^*) = 2^(-2^k). $
  $ lim_(k -> infinity) z_(k+1)/z_k^2
    = lim_(k -> infinity) 2^(-2^(k+1))/2^(-2^(k+1)) = 1. $
  Rate of convergence $p = 2$, rate constant $C = 1$.

+ $x_k = 3^(-k^2)$.

  $ x^* = 0, quad z_k = norm(x_k - x^*) = 3^(-k^2). $
  $ lim_(k -> infinity) z_(k+1)/z_k
    = lim_(k -> infinity) 3^(-(k+1)^2)/3^(-k^2)
    = lim_(k -> infinity) 3^(-(2k+1)) = 0. $
  Rate of convergence $p = 1$, rate constant $C = 0$.

+ $x_(k+1) = x_k slash 2 + 2 slash x_k$, $x_1 = 4$.

  $ x_(k+1) = x_k/2 + 2/x_k, quad x_1 = 4$. 
  $ x^* = 2, quad z_(k+1) = norm(x_(k+1) - x^*)
    = x_k/2 + 2/x_k - 2 = (x_k - 2)^2/(2x_k). $
  $ lim_(k -> infinity) z_(k+1)/z_k^2
    = lim_(k -> infinity) frac(frac((x_k - 2)^2, 2x_k), (x_k - 2)^2)
    = lim_(k -> infinity) 1/(2x_k) = 1/4. $
  Rate of convergence $p = 2$, rate constant $C = 1/4$.

#pagebreak()

= Problem 3.

Compute the *gradient* and the *Hessian* of the following functions (write in
vector or matrix form, rather than entrywise), give details:

+ $f(bv(x)) = (bv(a)^top bv(x))(bv(b)^top bv(x))$.

  $ nabla f(bv(x))
    &= (nabla (bv(a)^top bv(x)))(bv(b)^top bv(x))
       + (bv(a)^top bv(x))(nabla (bv(b)^top bv(x))) \
    &= bv(a)(bv(b)^top bv(x)) + (bv(a)^top bv(x))bv(b) \
    &= (bv(a)bv(b)^top + bv(b)bv(a)^top)bv(x). $
  $ nabla^2 f(bv(x)) = bv(a)bv(b)^top + bv(b)bv(a)^top. $

+ $f(bv(x)) = 1/2 norm(bv(A) bv(x) - bv(b))_2^2$.

  $ f(bv(x))
    &= 1/2 (bv(A)bv(x) - bv(b))^top (bv(A)bv(x) - bv(b)) \
    &= 1/2 (bv(x)^top bv(A)^top - bv(b)^top)(bv(A)bv(x) - bv(b)) \
    &= 1/2 bv(x)^top bv(A)^top bv(A)bv(x)
       - 1/2 bv(b)^top bv(A)bv(x) \
    &quad - 1/2 bv(x)^top bv(A)^top bv(b) + 1/2 bv(b)^top bv(b) \
    &= 1/2 bv(x)^top bv(A)^top bv(A)bv(x)
       - bv(b)^top bv(A)bv(x) + 1/2 bv(b)^top bv(b). $
  $ nabla f(bv(x))
    &= 1/2 dot 2bv(A)^top bv(A)bv(x) - bv(A)^top bv(b) \
    &= bv(A)^top (bv(A)bv(x) - bv(b)). $
  $ nabla^2 f(bv(x)) = bv(A)^top bv(A). $

+ $f(bv(x)) = log lr((sum_(i=1)^m exp(bv(a)_i^top bv(x) + b_i)))$.

  Let
  $ ell(x) = log x, quad h(bv(y)) = sum_(i=1)^m exp(y_i), quad
    g(bv(y)) = ell(h(bv(y))). $
  Then $f(bv(x)) = g(bv(A)bv(x) + bv(b))$, where
  $ bv(A) = mat(bv(a)_1^top; dots.v; bv(a)_m^top), quad
    bv(b) = vec(b_1, dots.v, b_m). $
  $ nabla g(bv(y)) &= ell'(h(bv(y))) nabla h(bv(y)) \
    &= 1/(sum_(i=1)^m exp(y_i)) vec(exp(y_1), exp(y_2), dots.v, exp(y_m)). $
  $ nabla f(bv(x))
    &= bv(A)^top nabla g(bv(A)bv(x) + bv(b)) \
    &= bv(A)^top 1/(sum_(i=1)^m exp(bv(a)_i^top bv(x) + b_i))
       vec(exp(bv(a)_1^top bv(x) + b_1), exp(bv(a)_2^top bv(x) + b_2), dots.v,
           exp(bv(a)_m^top bv(x) + b_m)) \
    &= 1/(bv(1)^top bv(z)) bv(A)^top bv(z), $
  where
  $ bv(z) = vec(exp(bv(a)_1^top bv(x) + b_1), exp(bv(a)_2^top bv(x) + b_2), dots.v,
      exp(bv(a)_m^top bv(x) + b_m)). $
  $ nabla^2 h(bv(y))
    = mat(exp(y_1), 0, dots.h, 0;
          0, exp(y_2), dots.h, 0;
          dots.v, dots.v, dots.down, dots.v;
          0, 0, dots.h, exp(y_m))
    = op("diag")(vec(exp(y_1), exp(y_2), dots.v, exp(y_m))). $
  $ nabla^2 g(bv(y))
    &= ell'(h(bv(y))) nabla^2 h(bv(y))
       + ell''(h(bv(y))) nabla h(bv(y)) nabla h(bv(y))^top \
    &= 1/(sum_(i=1)^m exp(y_i)) op("diag")(exp(y_1), dots, exp(y_m)) \
    &quad - 1/(sum_(i=1)^m exp(y_i))^2
      vec(exp(y_1), dots.v, exp(y_m)) vec(exp(y_1), dots.v, exp(y_m))^top. $
  $ nabla^2 g(bv(A)bv(x) + bv(b))
    = 1/(bv(1)^top bv(z)) op("diag")(bv(z))
      - 1/(bv(1)^top bv(z))^2 bv(z)bv(z)^top. $
  $ nabla^2 f(bv(x))
    &= bv(A)^top nabla^2 g(bv(A)bv(x) + bv(b))bv(A) \
    &= bv(A)^top lr(( 1/(bv(1)^top bv(z)) op("diag")(bv(z))
      - 1/(bv(1)^top bv(z))^2 bv(z)bv(z)^top )) bv(A). $

#pagebreak()

= Problem 4.

Which of the following sets are convex?

+ A slab, i.e., a set of the form
  ${bv(x) in RR^n | alpha <= bv(a)^top bv(x) <= beta}$.

  This set is convex.
  Let $bv(u), bv(v)$ be two points in the set.
  Let $bv(z) = theta bv(u) + (1-theta)bv(v)$.
  $ alpha <= bv(a)^top bv(u) <= beta, quad
    alpha <= bv(a)^top bv(v) <= beta. $
  Then
  $ theta alpha <= theta bv(a)^top bv(u) <= theta beta, $
  $ (1-theta)alpha <= (1-theta)bv(a)^top bv(v) <= (1-theta)beta. $
  Thus,
  $ theta alpha + (1-theta)alpha
    <= theta bv(a)^top bv(u) + (1-theta)bv(a)^top bv(v)
    <= theta beta + (1-theta)beta, $
  i.e.,
  $ alpha <= bv(a)^top (theta bv(u) + (1-theta)bv(v)) <= beta. $
  Hence, (a) is convex.

+ The set of points closer to a given point than a given set, i.e.,
  ${bv(x) | norm(bv(x) - bv(x)_0)_2 <= norm(bv(x) - bv(y))_2 "for all" bv(y) in S}$
  where $S subset.eq RR^n$.

  This set is convex.
  Let $bv(u), bv(v)$ be 2 points in the set.
  Let $bv(z) = theta bv(u) + (1-theta)bv(v)$. For all $bv(y) in S$ we have
  $ norm(bv(u) - bv(x)_0)_2 <= norm(bv(u) - bv(y))_2 $
  $ <=> norm(bv(u) - bv(x)_0)_2^2 <= norm(bv(u) - bv(y))_2^2 $
  $ <=> norm(bv(u))_2^2 - 2bv(u)^top bv(x)_0 + norm(bv(x)_0)_2^2
    <= norm(bv(u))_2^2 - 2bv(u)^top bv(y) + norm(bv(y))^2 $
  $ <=> 2bv(u)^top (bv(y) - bv(x)_0)
    <= norm(bv(y))^2 - norm(bv(x)_0)^2. $
  Similarly,
  $ 2bv(v)^top (bv(y) - bv(x)_0)
    <= norm(bv(y))^2 - norm(bv(x)_0)^2. $
  $ 2bv(z)^top (bv(y) - bv(x)_0)
    &= 2(theta bv(u) + (1-theta)bv(v))^top (bv(y) - bv(x)_0) \
    &= 2theta bv(u)^top (bv(y) - bv(x)_0)
       + 2(1-theta)bv(v)^top (bv(y) - bv(x)_0) \
    &<= theta (norm(bv(y))^2 - norm(bv(x)_0)^2)
       +  (1-theta)(norm(bv(y))^2 - norm(bv(x)_0)^2) \
    &= norm(bv(y))^2 - norm(bv(x)_0)^2. $
  Thus, $bv(z)$ is in the set. So it's convex.

+ The set of points closer to one set than another, i.e.,
  ${bv(x) | dist(bv(x), S) <= dist(bv(x), T)}$ where
  $S, T subset.eq RR^n$, and
  $dist(bv(x), S) = inf {norm(bv(x) - bv(z))_2 | bv(z) in S}$.

  This set is not convex.
  Take $S = {-1,1}$, $T = {0}$.
  $u = -1$ and $v = 1$ is in this set.
  But point $0 = 1/2 times (-1) + 1/2 times 1$ is not in this set.
  Thus, this set is not convex.

+ The set of points whose distance to *a* does not exceed a fixed fraction $theta$
  of the distance to *b*, i.e., the set
  ${bv(x) | norm(bv(x) - bv(a))_2 <= theta norm(bv(x) - bv(b))_2}$
  ($bv(a) != bv(b)$ and $0 <= theta <= 1$).

  Let $bv(u), bv(v)$ be 2 points in the set.
  $ bv(z) = lambda bv(u) + (1-lambda)bv(v). $
  $ norm(bv(x) - bv(a))_2 <= theta norm(bv(x) - bv(b))_2 $
  $ <=> norm(bv(x) - bv(a))_2^2 - theta^2 norm(bv(x) - bv(b))_2^2 <= 0 $
  $ <=> norm(bv(x))^2 - 2bv(a)^top bv(x) + norm(bv(a))^2
    - theta^2 norm(bv(x))^2 + 2theta^2 bv(b)^top bv(x) - theta^2 norm(bv(b))^2 <= 0 $
  $ <=> (1-theta^2)norm(bv(x))^2 + 2(theta^2 bv(b)^top - bv(a)^top)bv(x)
    <= theta^2 norm(bv(b))^2 - norm(bv(a))^2 $
$
    <=> norm(bv(x))^2 - (2(bv(a) - theta^2 bv(b))^top)/(1-theta^2) bv(x)
    <= (theta^2 norm(bv(b))^2 - norm(bv(a))^2)/(1-theta^2)
  $
  $ <=> norm(bv(x) - (bv(a) - theta^2 bv(b))/(1-theta^2))_2^2
    &<= (theta^2 norm(bv(b))^2 - norm(bv(a))^2)/(1-theta^2)
      + (norm(bv(a) - theta^2 bv(b))^2)/(1-theta^2)^2 \
    &= frac(lr( theta^2 norm(bv(b))^2 - theta^4 norm(bv(b))^2
         - norm(bv(a))^2 + theta^2 norm(bv(a))^2 \
         + norm(bv(a))^2 - 2theta^2 bv(a)^top bv(b) + theta^4 norm(bv(b))^2 ),
       (1-theta^2)^2) \
    &= (theta^2 norm(bv(a) - bv(b))_2^2)/(1-theta^2)^2. $
  So this is a ball. Denote
  $ bv(c) = (bv(a) - theta^2 bv(b))/(1-theta^2), quad
    r = (theta norm(bv(a) - bv(b))_2)/(1-theta^2). $
  Then the set can be writte as $norm(bv(x) - bv(c))_2 <= r$.
  $ lambda norm(bv(u) - bv(c))_2 <= lambda r, $
  $ (1-lambda)norm(bv(v) - bv(c))_2 <= (1-lambda)r. $
  $ r &>= lambda norm(bv(u) - bv(c))_2 + (1-lambda)norm(bv(v) - bv(c))_2 \
    &>= norm(lambda (bv(u) - bv(c)) + (1-lambda)(bv(v) - bv(c)))_2 \
    &= norm((lambda bv(u) + (1-lambda)bv(v)) - bv(c))_2 \
    &= norm(bv(z) - bv(c))_2. $
  So $bv(z)$ is in the set. Thus it's convex.

#pagebreak()
= AI Usage

#enum(numbering: "1.",
  [For readability, AI was used to #underline[extract the questions] and #underline[transcribe scans of my handwritten solutions] into LaTeX. The result was checked manually.],
  [I asked AI to #underline[suggest an approach to Problem 4(d)], but all derivations and solution steps were written by me.],
)
