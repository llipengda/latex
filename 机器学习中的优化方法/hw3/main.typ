#set document(title: "Homework 3")
#set page(paper: "a4", numbering: "1")
#set text(font: "New Computer Modern", size: 11pt, lang: "en")
#set par(justify: true, leading: 0.65em)
#set heading(numbering: none)
#set enum(numbering: "(a)", spacing: 0.65em)
#show heading: set text(size: 11pt)
#show heading: set block(above: 1.3em, below: 0.7em)
#show math.equation: set text(font: "New Computer Modern Math")

#let bv(s) = math.bold(math.upright(s))

#align(center)[
  #text(size: 20pt)[Homework 3]

  李鹏达 51295902062
]

#v(2em)

= Problem 1.

#[
#set par(justify: false, leading: 0.9em)
#show math.equation.where(block: true): set block(above: 1.2em, below: 1.2em)

Let $cal(C) subset.eq RR^d$ be a nonempty closed and convex set, and let $f$ be a#linebreak()
strongly convex function over $cal(C)$. Prove that $f$ has a unique#linebreak()
minimizer $bv(x)^*$ over $cal(C)$.

Let $bv(x)_0 in cal(C)$ be a point in $cal(C)$. \
Since $f$ is strongly convex,
$ vec(delim: #none, align: #left, gap: #0.15em, exists mu > 0, forall bv(x) in cal(C)) quad f(bv(x)) &>= f(bv(x)_0) + ⟨nabla f(bv(x)_0), bv(x)-bv(x)_0⟩ + mu/2 norm(bv(x)-bv(x)_0)_2^2 \
 &>= f(bv(x)_0) - norm(nabla f(bv(x)_0))_2 norm(bv(x)-bv(x)_0)_2 + mu/2 norm(bv(x)-bv(x)_0)_2^2 \
 &= f(bv(x)_0) + norm(bv(x)-bv(x)_0)_2 lr((mu/2 norm(bv(x)-bv(x)_0)_2 - norm(nabla f(bv(x)_0))_2)). $

Let $r = 2/mu norm(nabla f(bv(x)_0))_2$ and set $S = {bv(x) in cal(C) | norm(bv(x)-bv(x)_0)_2 <= r}$. \
Then $S$ is a nonempty closed and bounded set,#linebreak()
#h(9em)i.e., a compact set.

Since $f$ is continuous,
$ exists bv(x)^* in S, quad forall bv(x) in S, quad f(bv(x)^*) <= f(bv(x)). $
Then,#linebreak()
#h(1em)$forall bv(x) in cal(C)$, if $bv(x) in S$, we have $f(bv(x)^*) <= f(bv(x))$. \
#h(5em)If $bv(x) in cal(C) without S$, then $norm(bv(x)-bv(x)_0)_2 > r = 2/mu norm(nabla f(bv(x)_0))_2$. \
#h(9em)So $f(bv(x)) > f(bv(x)_0) >= f(bv(x)^*)$. \
That is, $bv(x)^*$ is a minimizer over $cal(C)$.

#pagebreak()

Suppose there exist two different minimizers $bv(x)^*, bv(y)^* in cal(C)$. \
Then $bv(x)^* != bv(y)^*$, $f(bv(x)^*) = f(bv(y)^*)$. \
Since $cal(C)$ is convex,#linebreak()
let $bv(z)^* = 1/2 bv(x)^* + 1/2 bv(y)^* in cal(C)$. \
Since $f$ is strictly convex,
$ f(bv(z)^*) < 1/2 f(bv(x)^*) + 1/2 f(bv(y)^*) = f(bv(x)^*). $
This contradicts the assumption that $bv(x)^*$ is a minimizer. \
So the minimizer is unique.

#pagebreak()
#set par(justify: true)

= Problem 2.

Consider the projected gradient descent algorithm introduced in the class. Suppose that for
some iteration $t$, $bv(x)_(t+1) = bv(x)_t$. Prove that in this case, $bv(x)_t$ is a minimizer of the
convex objective function $f$ over the closed and convex set $cal(C)$.

By the definition of the projected gradient descent,
$ bv(x)_(t+1) = P_(cal(C))(bv(x)_t - eta_t nabla f(bv(x)_t)). $
Because $bv(x)_(t+1) = bv(x)_t$, we have
$ P_(cal(C))(bv(x)_t - eta_t nabla f(bv(x)_t)) = bv(x)_t. $

By the properties of projection,
$ forall bv(x) in RR^d, quad forall bv(z) in cal(C), \
  ⟨bv(x) - P_(cal(C))(bv(x)), bv(z) - P_(cal(C))(bv(x))⟩ <= 0. $
Then we have $forall bv(z) in cal(C)$,
$ &⟨bv(x)_t - eta_t nabla f(bv(x)_t) - bv(x)_t, bv(z) - bv(x)_t⟩ \
  = &⟨-eta_t nabla f(bv(x)_t), bv(z) - bv(x)_t⟩ <= 0. $

Since $eta_t > 0$,
$ forall bv(z) in cal(C), quad ⟨-nabla f(bv(x)_t), bv(z) - bv(x)_t⟩ <= 0 \
  <=> bv(x)_t = bv(x)^* in limits(arg min)_(bv(x) in cal(C)) f(bv(x)). $

Then $bv(x)_t$ is a minimizer of $f$ over $cal(C)$.

#pagebreak()

]

= Problem 3.

Suppose $f$ is a $L$-smooth and $mu$-strongly convex function, $cal(C)$ is a closed and
convex set.

- Let $T(bv(x)) = P_(cal(C))(bv(x) - 1/L nabla f(bv(x)))$ and
  $g_(cal(C))(bv(x)) = L(bv(x) - T(bv(x)))$, show that
  $ ⟨ g_(cal(C))(bv(x)), bv(x) - bv(x)^* ⟩
    >= mu/2 norm(bv(x) - bv(x)^*)_2^2 + 1/(2L) norm(g_(cal(C))(bv(x)))_2^2. $

  Since $f$ is $L$-smooth,
  $ f(T(bv(x))) <= f(bv(x)) + ⟨nabla f(bv(x)), T(bv(x))-bv(x)⟩ + L/2 norm(T(bv(x))-bv(x))_2^2. $
  Since $f$ is $mu$-strongly convex,
  $ f(bv(x)^*) >= f(bv(x)) + ⟨nabla f(bv(x)), bv(x)^*-bv(x)⟩ + mu/2 norm(bv(x)-bv(x)^*)_2^2. $
  Subtracting the second inequality from the first, we have
  $ f(T(bv(x)))-f(bv(x)^*) <= ⟨nabla f(bv(x)), T(bv(x))-bv(x)^*⟩ + L/2 norm(T(bv(x))-bv(x))_2^2 - mu/2 norm(bv(x)-bv(x)^*)_2^2. $

  By the properties of projection,
  $ forall bv(u) in RR^d, quad forall bv(z) in cal(C), \
    ⟨bv(u)-P_(cal(C))(bv(u)), bv(z)-P_(cal(C))(bv(u))⟩ <= 0. $
  Let $bv(u)=bv(x)-1/L nabla f(bv(x))$ and $bv(z)=bv(x)^*$. \
  Then $P_(cal(C))(bv(u))=T(bv(x))$, so
  $ ⟨bv(x)-1/L nabla f(bv(x))-T(bv(x)), bv(x)^*-T(bv(x))⟩ <= 0. $
  Since $g_(cal(C))(bv(x))=L(bv(x)-T(bv(x)))$, multiplying by $L$ gives
  $ ⟨g_(cal(C))(bv(x))-nabla f(bv(x)), bv(x)^*-T(bv(x))⟩ <= 0. $
  That is,
  $ ⟨nabla f(bv(x)), T(bv(x))-bv(x)^*⟩ <= ⟨g_(cal(C))(bv(x)), T(bv(x))-bv(x)^*⟩. $

  #colbreak()

  Since $T(bv(x))=bv(x)-1/L g_(cal(C))(bv(x))$, we have
  $ &f(T(bv(x)))-f(bv(x)^*) \
    &<= ⟨g_(cal(C))(bv(x)),T(bv(x))-bv(x)^*⟩ + L/2 norm(T(bv(x))-bv(x))_2^2 - mu/2 norm(bv(x)-bv(x)^*)_2^2 \
    &= ⟨g_(cal(C))(bv(x)),bv(x)-1/L g_(cal(C))(bv(x))-bv(x)^*⟩ + 1/(2L) norm(g_(cal(C))(bv(x)))_2^2 - mu/2 norm(bv(x)-bv(x)^*)_2^2 \
    &= ⟨g_(cal(C))(bv(x)),bv(x)-bv(x)^*⟩ - 1/L norm(g_(cal(C))(bv(x)))_2^2 + 1/(2L) norm(g_(cal(C))(bv(x)))_2^2 - mu/2 norm(bv(x)-bv(x)^*)_2^2 \
    &= ⟨g_(cal(C))(bv(x)),bv(x)-bv(x)^*⟩ - 1/(2L) norm(g_(cal(C))(bv(x)))_2^2 - mu/2 norm(bv(x)-bv(x)^*)_2^2. $
  Since $bv(x)^*$ is a minimizer over $cal(C)$ and $T(bv(x)) in cal(C)$,
  $ f(T(bv(x)))-f(bv(x)^*) >= 0. $
  So
  $ ⟨g_(cal(C))(bv(x)),bv(x)-bv(x)^*⟩ >= mu/2 norm(bv(x)-bv(x)^*)_2^2 + 1/(2L) norm(g_(cal(C))(bv(x)))_2^2. $

#pagebreak()

- Show the projected gradient descent with $eta = 1 slash L$ has the following convergence rate:
  $ norm(bv(x)_t - bv(x)^*)_2^2
    <= lr((1 - mu/L))^t norm(bv(x)_0 - bv(x)^*)_2^2. $

  Since $eta=1 slash L$, we have
  $ bv(x)_(t+1) = T(bv(x)_t) = bv(x)_t-1/L g_(cal(C))(bv(x)_t). $
  Then
  $ norm(bv(x)_(t+1)-bv(x)^*)_2^2
    &= norm(bv(x)_t-bv(x)^*-1/L g_(cal(C))(bv(x)_t))_2^2 \
    &= norm(bv(x)_t-bv(x)^*)_2^2 - 2/L ⟨g_(cal(C))(bv(x)_t),bv(x)_t-bv(x)^*⟩ + 1/L^2 norm(g_(cal(C))(bv(x)_t))_2^2. $

  By the first part,
  $ ⟨g_(cal(C))(bv(x)_t),bv(x)_t-bv(x)^*⟩ >= mu/2 norm(bv(x)_t-bv(x)^*)_2^2 + 1/(2L) norm(g_(cal(C))(bv(x)_t))_2^2. $
  Substituting this inequality, we have
  $ &norm(bv(x)_(t+1)-bv(x)^*)_2^2 \
    &<= norm(bv(x)_t-bv(x)^*)_2^2 - 2/L lr((mu/2 norm(bv(x)_t-bv(x)^*)_2^2 + 1/(2L) norm(g_(cal(C))(bv(x)_t))_2^2)) + 1/L^2 norm(g_(cal(C))(bv(x)_t))_2^2 \
    &= norm(bv(x)_t-bv(x)^*)_2^2 - mu/L norm(bv(x)_t-bv(x)^*)_2^2 - 1/L^2 norm(g_(cal(C))(bv(x)_t))_2^2 + 1/L^2 norm(g_(cal(C))(bv(x)_t))_2^2 \
    &= lr((1-mu/L)) norm(bv(x)_t-bv(x)^*)_2^2. $

  Since $0 < mu <= L$, we have $1-mu/L >= 0$. \
  Applying the same inequality repeatedly,
  $ norm(bv(x)_t-bv(x)^*)_2^2 &<= lr((1-mu/L)) norm(bv(x)_(t-1)-bv(x)^*)_2^2 \
      &<= lr((1-mu/L))^2 norm(bv(x)_(t-2)-bv(x)^*)_2^2 \
      &quad dots.v \
      &<= lr((1-mu/L))^t norm(bv(x)_0-bv(x)^*)_2^2. $

#pagebreak()
= AI Usage

#enum(numbering: "1.",
  [I used AI to #underline[extract the questions], #underline[transcribe my handwritten solutions to Problems 1 and 2], and format the proofs in LaTeX.],
  [I asked AI to suggest #underline[how to prove that a minimizer exists in Problem 1] and #underline[how to approach both parts of Problem 3].],
)
