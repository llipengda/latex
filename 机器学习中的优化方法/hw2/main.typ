// Questions transcribed from OptML_hw2.pdf; answers transcribed from handwritten notes.
// Compile: typst compile main.typ

#set document(title: "Homework 2")
#set page(paper: "a4", numbering: "1")
#set text(font: "New Computer Modern", size: 11pt, lang: "en")
#set par(justify: true, leading: 0.65em)
#set heading(numbering: none)
#set enum(numbering: "(a)", spacing: 0.65em)
#show heading: set text(size: 11pt)
#show heading: set block(above: 1.3em, below: 0.7em)
#show math.equation: set text(font: "New Computer Modern Math")

#let bv(s) = math.bold(math.upright(s))
#let dom = math.op("dom")

#align(center)[
  #text(size: 20pt)[Homework 2]

  李鹏达 51295902062
]

#v(2em)

= Problem 1.

Judge which of the following functions are (strict) convex.

+ $f(x_1, x_2) = x_1 x_2$, $x_1 > 0, x_2 > 0$.

  Domain ${(x_1, x_2) | x_1 > 0, x_2 > 0}$ is convex.
  $ nabla f(x_1, x_2) = vec(x_2, x_1), quad
    nabla^2 f(x_1, x_2) = mat(0, 1; 1, 0). $
  Let $bv(v) = vec(1, -1)$.
  $ bv(v)^top nabla^2 f(x_1, x_2) bv(v)
    &= mat(1, -1) mat(0, 1; 1, 0) vec(1, -1) \
    &= mat(-1, 1) vec(1, -1) = -2 < 0. $
  Thus, $nabla^2 f(x_1, x_2) succ.eq.not 0$.

  So $f$ is not convex.

+ $f(x_1, x_2) = 1 slash (x_1 x_2)$, $x_1 > 0, x_2 > 0$.

  Domain ${(x_1, x_2) | x_1 > 0, x_2 > 0}$ is convex.
  $ nabla f(x_1, x_2) = vec(-1/(x_1^2 x_2), -1/(x_1 x_2^2)), $
  $ nabla^2 f(x_1, x_2) = mat(2/(x_1^3 x_2), 1/(x_1^2 x_2^2);
    1/(x_1^2 x_2^2), 2/(x_1 x_2^3)). $
  Let $bv(x) = vec(u, v)$ be a nonzero vector.
  $ bv(x)^top nabla^2 f(x_1, x_2) bv(x)
    &= (2u^2)/(x_1^3 x_2) + (2u v)/(x_1^2 x_2^2) + (2v^2)/(x_1 x_2^3) \
    &= 1/(x_1 x_2) lr([lr((u/x_1 + v/x_2))^2 + u^2/x_1^2 + v^2/x_2^2]) > 0. $
  Thus $nabla^2 f(x_1, x_2) succ 0$.

  So $f$ is strictly convex.

  #colbreak()

+ $f(x_1, x_2) = x_1^2 slash x_2$, $x_2 > 0$.

  Domain ${(x_1, x_2) | x_2 > 0}$ is convex.
  $ nabla f(x_1, x_2) = vec((2x_1)/x_2, -x_1^2/x_2^2), $
  $ nabla^2 f(x_1, x_2) = mat(2/x_2, -(2x_1)/x_2^2;
    -(2x_1)/x_2^2, (2x_1^2)/x_2^3). $
  For any nonzero $bv(x) = vec(u, v)$,
  $ bv(x)^top nabla^2 f(x_1, x_2) bv(x)
    &= 2/x_2 mat(u - x_1/x_2 v, -x_1/x_2 u + x_1^2/x_2^2 v) vec(u, v) \
    &= 2/x_2 lr((u - x_1/x_2 v))^2 >= 0. $
  Therefore, $nabla^2 f(x_1, x_2) succ.eq 0$.

  So $f$ is convex.

#pagebreak()

= Problem 2.

Prove that $f: RR^n -> RR$ is convex if and only of for every
$bv(x) != bv(y) in dom f$, the function
$g(t) = f(t bv(x) + (1 - t)bv(y))$ is a convex function on $[0, 1]$.

$arrow.r.double$: Suppose $f$ is convex,
then for any $t_1, t_2 in [0, 1]$, $theta in [0, 1]$,
$ g(theta t_1 + (1-theta)t_2)
  &= f(lr([theta t_1 + (1-theta)t_2])bv(x) + (1-lr([theta t_1 + (1-theta)t_2]))bv(y)) \
  &= f(theta lr([t_1 bv(x) + (1-t_1)bv(y)]) + (1-theta)lr([t_2 bv(x) + (1-t_2)bv(y)])) \
  &<= theta f(t_1 bv(x) + (1-t_1)bv(y)) + (1-theta)f(t_2 bv(x) + (1-t_2)bv(y)) \
  &= theta g(t_1) + (1-theta)g(t_2). $
Thus, $g$ is convex.

$arrow.l.double$: Suppose $g$ is convex.
Then for any $t_1, t_2 in [0, 1]$, $theta in [0, 1]$,
$ g(theta t_1 + (1-theta)t_2) <= theta g(t_1) + (1-theta)g(t_2). $
Let $vec(t_1, t_2) = vec(1, 0)$, then
$ g(theta) <= theta g(1) + (1-theta)g(0). $
By the definition of $g$,
$ <=> f(theta bv(x) + (1-theta)bv(y)) <= theta f(bv(x)) + (1-theta)f(bv(y)). $
Hence, $f$ is convex.

#pagebreak()

= Problem 3.

Judge whether the following functions are smooth.

+ $f(x) = sin x$.

  $ f'(x) = cos x, quad f''(x) = -sin x. $
  So, $-1 <= f''(x) <= 1$.

  Since $f$ only have one variable.
  $ f "is smooth" <=> -L <= f''(x) <= L. $
  Take $L = 1$. Then $f$ is 1-smooth.

+ $f(bv(x)) = norm(bv(x))_1$, $bv(x) in RR^d$.

  $ f(bv(x)) = norm(bv(x))_1 = sum_(i=1)^d abs(x_i). $
  At $bv(x) = bv(0)$,
  $ lim_(t -> 0^+) (f(t bv(e)_1) - f(bv(0)))/t = lim_(t -> 0^+) abs(t)/t = 1, $
  $ lim_(t -> 0^-) (f(t bv(e)_1) - f(bv(0)))/t = lim_(t -> 0^-) abs(t)/t = -1. $
  Thus, $f$ is not differentiable at $bv(0)$.

  So it's not smooth.

#pagebreak()

= Problem 4.

Judge whether the following functions are strongly convex.

+ $f(bv(x)) = sum_(i=1)^m (bv(a)_i^top bv(x) - b_i)^2$,
  $bv(a)_i, bv(x) in RR^d$, $m > d$.

  $ nabla f(bv(x)) = sum_(i=1)^m 2(bv(a)_i^top bv(x) - b_i)bv(a)_i, $
  $ nabla^2 f(bv(x)) = 2sum_(i=1)^m bv(a)_i bv(a)_i^top. $
  Let $bv(v)$ be a nonzero vector.
  $ bv(v)^top nabla^2 f(bv(x)) bv(v)
    = 2sum_(i=1)^m bv(v)^top bv(a)_i bv(a)_i^top bv(v)
    = 2sum_(i=1)^m (bv(a)_i^top bv(v))^2 >= 0. $
  But it is possible $bv(a)_i^top bv(v) = 0$.

  Then $bv(v)^top nabla^2 f(bv(x)) bv(v) >= mu norm(bv(v))_2^2 > 0$ is not ensured.

  So, $f$ is not necessarily strongly convex.

+ $f(x_1, x_2) = 1 slash (x_1 x_2)$, $x_1 > 0, x_2 > 0$.

  From Problem 1, we have
  $ nabla^2 f(x_1, x_2) = mat(2/(x_1^3 x_2), 1/(x_1^2 x_2^2);
    1/(x_1^2 x_2^2), 2/(x_1 x_2^3)). $
  Suppose $f$ is strongly convex,
  then
  $ nabla^2 f(x_1, x_2) succ.eq mu I
    <=> bv(v)^top nabla^2 f(x_1, x_2) bv(v) >= mu norm(bv(v))_2^2 > 0 $
  for any nonzero $bv(v)$.

  Take $vec(x_1, x_2) = vec(t, t)$, $bv(v) = vec(1, 0)$.
  $ bv(v)^top nabla^2 f(t, t) bv(v) = 2/t^4 >= mu norm(bv(v))_2^2 = mu. $
  But when $t -> +infinity$, $2/t^4 -> 0$.

  So there do not exist such $mu$.

  $f$ is not strongly convex.

#pagebreak()

= Problem 5.

+ Suppose that $f: RR^d -> RR$ is $alpha$-strongly convex and
  $beta$-smooth for some $beta > alpha$. Show that
  $h(bv(x)) = f(bv(x)) - alpha/2 norm(bv(x))^2$ is
  $(beta - alpha)$-smooth.

  Since $f$ is $alpha$-strongly convex, $h$ is convex.
  $ nabla h(bv(x)) = nabla f(bv(x)) - alpha bv(x). $
  Since $f$ is $beta$-smooth,
  $ f(bv(y)) <= f(bv(x)) + lr(〈nabla f(bv(x)), bv(y)-bv(x)〉)
    + beta/2 norm(bv(x)-bv(y))_2^2. $
  Then
  $ h(bv(y))
    &= f(bv(y)) - alpha/2 norm(bv(y))_2^2 \
    &<= f(bv(x)) + lr(〈nabla f(bv(x)), bv(y)-bv(x)〉) \
    &quad + beta/2 norm(bv(x)-bv(y))_2^2 - alpha/2 norm(bv(y))_2^2 \
    &= f(bv(x)) - alpha/2 norm(bv(x))_2^2 \
    &quad + lr(〈nabla f(bv(x))-alpha bv(x), bv(y)-bv(x)〉)
      + (beta-alpha)/2 norm(bv(x)-bv(y))_2^2 \
    &= h(bv(x)) + lr(〈nabla h(bv(x)), bv(y)-bv(x)〉)
      + (beta-alpha)/2 norm(bv(x)-bv(y))_2^2. $
  So $h$ is $(beta-alpha)$-smooth.

  #colbreak()

+ Suppose that $f: RR^d -> RR$ is $alpha$-strongly convex and
  $g: RR^d -> RR$ is $beta$-smooth. Prove that the function
  $h(bv(x)) = f(bv(x)) - g(bv(x))$ is convex if $alpha >= beta$.
  Is the converse true?

  Since $f$ is $alpha$-strongly convex and $g$ is $beta$-smooth,
  $ f(bv(y)) >= f(bv(x)) + lr(〈nabla f(bv(x)), bv(y)-bv(x)〉)
    + alpha/2 norm(bv(x)-bv(y))_2^2, $
  $ g(bv(y)) <= g(bv(x)) + lr(〈nabla g(bv(x)), bv(y)-bv(x)〉)
    + beta/2 norm(bv(x)-bv(y))_2^2. $
  Then
  $ h(bv(y))
    &= f(bv(y))-g(bv(y)) \
    &>= h(bv(x)) + lr(〈nabla h(bv(x)), bv(y)-bv(x)〉)
      + (alpha-beta)/2 norm(bv(x)-bv(y))_2^2 \
    &>= h(bv(x)) + lr(〈nabla h(bv(x)), bv(y)-bv(x)〉). $
  So $h$ is convex.

  The converse is not true. Take
  $ f(x) = 1/2 x^2, quad g(x) = -x^2. $
  $ f'(x) = x, quad f''(x) = 1. $
  Since $f''(x) >= 1$ for all $x in RR$, $f$ is $1$-strongly convex.
  $ g'(x) = -2x, quad g''(x) = -2. $
  Since $-2 <= g''(x) <= 2$ for all $x in RR$, $g$ is $2$-smooth.
  $ h(x) = f(x)-g(x) = 3/2 x^2 $
  is convex, but $alpha = 1 < 2 = beta$.

  #colbreak()

+ Suppose that $f: RR^d -> RR$ is $mu$-strongly convex and
  $L$-smooth. Show that
  $ lr(〈 nabla f(bv(x)) - nabla f(bv(y)), bv(x) - bv(y) 〉)
    >= (mu L)/(mu + L) norm(bv(x) - bv(y))_2^2
       + 1/(mu + L) norm(nabla f(bv(x)) - nabla f(bv(y)))_2^2. $
  (hint: by the conclusion of (a),
  $h(bv(x)) = f(bv(x)) - mu/2 norm(bv(x))^2$ is
  $(L - mu)$-smooth and convex.)

  Let
  $ h(bv(x)) = f(bv(x)) - mu/2 norm(bv(x))_2^2. $
  From (a), $h$ is $(L-mu)$-smooth and convex.
  $ nabla h(bv(x)) = nabla f(bv(x)) - mu bv(x). $
  Then
  $ lr(〈nabla h(bv(x))-nabla h(bv(y)), bv(x)-bv(y)〉)
    >= 1/(L-mu) norm(nabla h(bv(x))-nabla h(bv(y)))_2^2. $
  Thus,
  $ &(L-mu) lr(〈nabla f(bv(x))-nabla f(bv(y)), bv(x)-bv(y)〉) \
    &quad - mu(L-mu) norm(bv(x)-bv(y))_2^2 \
    &>= norm(nabla f(bv(x))-nabla f(bv(y))-mu(bv(x)-bv(y)))_2^2 \
    &= norm(nabla f(bv(x))-nabla f(bv(y)))_2^2 \
    &quad - 2mu lr(〈nabla f(bv(x))-nabla f(bv(y)), bv(x)-bv(y)〉)
      + mu^2 norm(bv(x)-bv(y))_2^2. $
  So
  $ &(L+mu) lr(〈nabla f(bv(x))-nabla f(bv(y)), bv(x)-bv(y)〉) \
    &quad >= norm(nabla f(bv(x))-nabla f(bv(y)))_2^2
      + mu L norm(bv(x)-bv(y))_2^2. $
  Therefore,
  $ &lr(〈nabla f(bv(x))-nabla f(bv(y)), bv(x)-bv(y)〉) \
    &quad >= (mu L)/(mu+L) norm(bv(x)-bv(y))_2^2
      + 1/(mu+L) norm(nabla f(bv(x))-nabla f(bv(y)))_2^2. $



#pagebreak()

= Problem 6.

If the convex function $f$ satisfies
$ lr(〈 nabla f(bv(x)), bv(x) - bv(x)^* 〉)
  >= mu/2 norm(bv(x) - bv(x)^*)_2^2
     + 1/(2L) norm(nabla f(bv(x)))_2^2, quad forall bv(x) $
where $bv(x)^*$ is the minimizer, show that gradient descent with
$eta_t = eta = 1/L$ outputs
$ norm(bv(x)_t - bv(x)^*)_2^2
  <= lr((1 - mu/L))^t norm(bv(x)_0 - bv(x)^*)_2^2. $

From the gradient descent update rule,
$ bv(x)_(t+1) = bv(x)_t - 1/L nabla f(bv(x)_t). $
Then
$ norm(bv(x)_(t+1) - bv(x)^*)_2^2
  &= norm(bv(x)_t - bv(x)^* - 1/L nabla f(bv(x)_t))_2^2 \
  &= norm(bv(x)_t - bv(x)^*)_2^2 \
  &quad - 2/L lr(〈nabla f(bv(x)_t), bv(x)_t - bv(x)^*〉)
    + 1/L^2 norm(nabla f(bv(x)_t))_2^2 \
  &<= norm(bv(x)_t - bv(x)^*)_2^2
    - mu/L norm(bv(x)_t - bv(x)^*)_2^2 \
  &quad - 1/L^2 norm(nabla f(bv(x)_t))_2^2
    + 1/L^2 norm(nabla f(bv(x)_t))_2^2 \
  &= lr((1-mu/L)) norm(bv(x)_t - bv(x)^*)_2^2. $
So, applying this inequality repeatedly,
$ norm(bv(x)_t - bv(x)^*)_2^2
  <= lr((1-mu/L))^t norm(bv(x)_0 - bv(x)^*)_2^2. $


#pagebreak()
= AI Usage

#enum(numbering: "1.",
  [For readability, AI was used to #underline[extract the questions] and #underline[transcribe scans of my handwritten solutions] into LaTeX. The result was checked manually.],
  [I asked AI to #underline[suggest an approach to Problem 5(c) and 6.]],
)