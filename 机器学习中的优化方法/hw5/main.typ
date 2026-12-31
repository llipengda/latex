#set document(title: "Homework 5")
#set page(paper: "a4", margin: (x: 18mm, y: 17mm), numbering: "1")
#set text(font: "New Computer Modern", size: 11pt, lang: "en")
#set par(justify: true, leading: 0.65em)
#set heading(numbering: none)
#show heading: set text(size: 11pt)
#show heading: set block(above: 1.3em, below: 0.7em)
#show math.equation: set text(font: "New Computer Modern Math")

#let bv(s) = math.bold(math.upright(s))
#let part(label) = box(width: 1.7em)[(#label)]
#let step-label(body) = box(width: 3.4em, body)

#let solution(body, compact: false) = {
  v(9mm, weak: true)
  set par(justify: false, leading: 0.75em)
  show math.equation.where(block: true): set align(left)
  show math.equation.where(block: true): set block(inset: (left: 1.7em))
  if compact {
    set par(leading: 0.50em, spacing: 0.68em)
    show math.equation.where(block: true): set block(above: 0.60em, below: 0.60em)
    body
  } else {
    body
  }
}

#align(center)[
  #text(size: 20pt)[Homework 5]

  李鹏达 51295902062
]

// Due date: Dec 31st
#let prox = math.op("prox")
#let amin = math.op("arg min", limits: true)
#let proj = $cal(P)_(cal(C))$

= Problem 1.

For each of the following convex functions, compute the proximal operator:

#part[a]$f(bv(x)) = norm(bv(x))_2$;

#solution(compact: true)[
Let $g(x)=x$, #h(1em) $x in [0,+infinity)$.

Then $f(bv(x))=g(norm(bv(x))_2)$.

When $bv(x) != bv(0)$,
$ prox_f (bv(x)) = prox_g (norm(bv(x))_2) bv(x)/norm(bv(x))_2. $

By definition,
$ prox_g (x) = amin_(z>=0) {1/2 (x-z)^2 + z}. $

Let $h(z)=1/2 (x-z)^2+z$.
$ h'(z)=z-x+1, quad h''(z)=1. $

Setting $h'(z)=0$, we have $z=x-1$.

$ & #step-label[Then] "if" x>=1, quad z=x-1>=0, quad amin_(z>=0) h(z)=x-1. \
  & #step-label[] "if" x<1, quad h'(z)=z-x+1>0, quad h(z) "is strictly increasing on" [0,+infinity), \
  & #step-label[] "so" quad amin_(z>=0) h(z)=0. $

$ "Hence," quad prox_g (x) = max{x-1,0}, quad
  prox_f (bv(x)) = max{norm(bv(x))_2-1,0} bv(x)/norm(bv(x))_2. $

When $bv(x)=bv(0)$,
$ prox_f (bv(x))=bv(0), quad "obviously." $

Thus,
$ prox_f (bv(x)) = cases(
  max{norm(bv(x))_2-1,0} bv(x)/norm(bv(x))_2\, & quad bv(x)!=bv(0),
  bv(0)\, & quad bv(x)=bv(0).
) $
]

#v(6.5mm, weak: true)

#part[b]$f(bv(x)) = -sum_(i=1)^d log(x_i), bv(x) in RR^d$;

#solution(compact: true)[
By definition,
$ prox_f (bv(x))
  &= amin_(bv(z): z_i>0) {1/2 norm(bv(x)-bv(z))_2^2 - sum_(i=1)^d log(z_i)} \
  &= amin_(bv(z): z_i>0) {1/2 sum_(i=1)^d (x_i-z_i)^2 - sum_(i=1)^d log(z_i)} \
  &= amin_(bv(z): z_i>0) sum_(i=1)^d {1/2 (x_i-z_i)^2-log(z_i)}. $

$ "So," quad (prox_f (bv(x)))_i = amin_(z_i>0) {1/2 (x_i-z_i)^2-log(z_i)}. $

Let $h(z_i)=1/2 (x_i-z_i)^2-log(z_i)$.
$ h'(z_i)=z_i-x_i-1/z_i, quad h''(z_i)=1+1/z_i^2>0. $
$h(z_i)$ is strictly convex.

$ & #step-label[Set] h'(z_i)=z_i-x_i-1/z_i=0 quad <=> quad z_i^2-x_i z_i-1=0. \
  & #step-label[] z_i=(x_i plus.minus sqrt(x_i^2+4))/2, quad "since" z_i>0, quad z_i=(x_i+sqrt(x_i^2+4))/2. \
  & #step-label[Then] amin_(z_i>0) h(z_i)=(x_i+sqrt(x_i^2+4))/2. $

$ "Hence," quad (prox_f (bv(x)))_i=(x_i+sqrt(x_i^2+4))/2. $
]

#v(6.5mm, weak: true)
#part[c]$f(bv(x)) = inf_(bv(y) in cal(C)) norm(bv(x) - bv(y))_2$, where $cal(C)$ is a closed convex set.

#solution(compact: true)[
Since $cal(C)$ is closed and convex, #h(0.5em)
$f(bv(x))=inf_(bv(y) in cal(C)) norm(bv(x)-bv(y))_2=min_(bv(y) in cal(C)) norm(bv(x)-bv(y))_2$.

By definition,
$ prox_f (bv(x)) &= amin_(bv(z)) {1/2 norm(bv(x)-bv(z))_2^2 + min_(bv(y) in cal(C)) norm(bv(z)-bv(y))_2} \
  &= amin_(bv(z)) min_(bv(y) in cal(C)) {1/2 norm(bv(x)-bv(z))_2^2 + norm(bv(z)-bv(y))_2}. $

$ "Considering that" quad min_(bv(z)) min_(bv(y) in cal(C)) {dots.c}
  = min_(bv(y) in cal(C)) min_(bv(z)) {1/2 norm(bv(x)-bv(z))_2^2 + norm(bv(z)-bv(y))_2}, $
$ "let" quad bv(z)(bv(y))=amin_(bv(z)) {1/2 norm(bv(x)-bv(z))_2^2+norm(bv(z)-bv(y))_2}. $

Let $bv(u)=bv(z)-bv(y)$.
$ bv(z)(bv(y))=bv(y)+amin_(bv(u)) {1/2 norm((bv(x)-bv(y))-bv(u))_2^2+norm(bv(u))_2}. $

By (a), for $bv(x)!=bv(y)$, we have
$ amin_(bv(u)) {1/2 norm((bv(x)-bv(y))-bv(u))_2^2+norm(bv(u))_2}
  = max{norm(bv(x)-bv(y))_2-1,0} (bv(x)-bv(y))/norm(bv(x)-bv(y))_2. $

$ bv(z)(bv(y)) &= bv(y)+max{norm(bv(x)-bv(y))_2-1,0} (bv(x)-bv(y))/norm(bv(x)-bv(y))_2. $

$ bv(z)(bv(y)) = cases(
  bv(x)-(bv(x)-bv(y))/norm(bv(x)-bv(y))_2\, & quad norm(bv(x)-bv(y))_2>1,
  bv(y)\, & quad norm(bv(x)-bv(y))_2<=1.
) $

$ min_(bv(z)) {1/2 norm(bv(x)-bv(z))_2^2 + norm(bv(z)-bv(y))_2}
  &= 1/2 norm(bv(x)-bv(z)(bv(y)))_2^2+norm(bv(z)(bv(y))-bv(y))_2 \
  &= cases(
    norm(bv(x)-bv(y))_2-1/2\, & quad norm(bv(x)-bv(y))_2>1,
    1/2 norm(bv(x)-bv(y))_2^2\, & quad norm(bv(x)-bv(y))_2<=1.
  ) $

$ "Let" quad h(t)=cases(t-1/2\, & quad t>1, 1/2 t^2\, & quad 0<=t<=1.) $

$ min_(bv(z)) {1/2 norm(bv(x)-bv(z))_2^2+norm(bv(z)-bv(y))_2}
  = h(norm(bv(x)-bv(y))_2). $

$ "Consider" quad min_(bv(y) in cal(C)) h(norm(bv(x)-bv(y))_2). $

$ h'(t)=cases(1\, & quad t>1, t\, & quad 0<t<=1.) quad quad h(t) "is strictly increasing on" [0,+infinity). $

$ "Then" quad bv(y)^ast &= amin_(bv(y) in cal(C)) h(norm(bv(x)-bv(y))_2)
  = amin_(bv(y) in cal(C)) norm(bv(x)-bv(y))_2 \
  &= proj (bv(x)). $

$ t^ast = norm(bv(x)-bv(y)^ast)_2 = norm(bv(x)-proj (bv(x)))_2
  = inf_(bv(y) in cal(C)) norm(bv(x)-bv(y))_2 = f(bv(x)). $

$ prox_f (bv(x)) &= bv(z)^ast \
  &= amin_(bv(z)) min_(bv(y) in cal(C)) {1/2 norm(bv(x)-bv(z))_2^2+norm(bv(z)-bv(y))_2} \
  &= bv(z)(bv(y)^ast) \
  &= cases(
    bv(x)-(bv(x)-proj (bv(x)))/norm(bv(x)-proj (bv(x)))_2\, & quad f(bv(x))>1,
    proj (bv(x))\, & quad f(bv(x))<=1.
  ) $
]

#v(6.5mm, weak: true)
#part[d]$f(bv(x)) = 1/2 (inf_(bv(y) in cal(C)) norm(bv(x) - bv(y))_2)^2$, where $cal(C)$ is a closed convex set.

#solution(compact: true)[
Since $cal(C)$ is closed and convex, and $y=x^2$ is increasing on $[0,+infinity)$,
$ f(bv(x))=1/2 (min_(bv(y) in cal(C)) norm(bv(x)-bv(y))_2)^2
  = min_(bv(y) in cal(C)) 1/2 norm(bv(x)-bv(y))_2^2. $

By definition,
$ prox_f (bv(x)) &= amin_(bv(z)) {1/2 norm(bv(x)-bv(z))_2^2 + min_(bv(y) in cal(C)) 1/2 norm(bv(z)-bv(y))_2^2} \
  &= amin_(bv(z)) min_(bv(y) in cal(C)) {1/2 norm(bv(x)-bv(z))_2^2 + 1/2 norm(bv(z)-bv(y))_2^2}. $

Consider that
$ & min_(bv(z)) min_(bv(y) in cal(C)) {1/2 norm(bv(x)-bv(z))_2^2 + 1/2 norm(bv(z)-bv(y))_2^2} \
  = & min_(bv(y) in cal(C)) min_(bv(z)) {1/2 norm(bv(x)-bv(z))_2^2 + 1/2 norm(bv(z)-bv(y))_2^2}. $

$ "Let" quad h(bv(z)) &= 1/2 norm(bv(x)-bv(z))_2^2 + 1/2 norm(bv(z)-bv(y))_2^2, \
  bv(z)(bv(y)) &= amin_(bv(z)) h(bv(z)). $

$ nabla h(bv(z))=bv(z)-bv(x)+bv(z)-bv(y)=2bv(z)-bv(x)-bv(y). $

$ nabla^2 h(bv(z))=2I succ 0, quad "so" h "is strictly convex." $

$ "Setting" quad nabla h(bv(z))=bv(0), quad "we have" quad bv(z)=(bv(x)+bv(y))/2. $

$ "Hence," quad bv(z)(bv(y))=(bv(x)+bv(y))/2. $

$ min_(bv(z)) h(bv(z)) &= 1/2 norm(bv(x)-bv(z)(bv(y)))_2^2 + 1/2 norm(bv(z)(bv(y))-bv(y))_2^2 \
  &= 1/4 norm(bv(x)-bv(y))_2^2. $

$ "Consider" quad min_(bv(y) in cal(C)) {1/4 norm(bv(x)-bv(y))_2^2}. $

$ bv(y)^ast &= amin_(bv(y) in cal(C)) {1/4 norm(bv(x)-bv(y))_2^2} \
  &= amin_(bv(y) in cal(C)) norm(bv(x)-bv(y))_2^2 \
  &= proj (bv(x)). $

Then
$ prox_f (bv(x)) &= bv(z)^ast \
  &= bv(z)(bv(y)^ast) \
  &= (bv(x)+proj (bv(x)))/2. $
]

#pagebreak()

= Problem 2. (Extended Moreau decomposition)

Suppose $f$ is closed and convex, and $lambda > 0$, show that
$ bv(x) = prox_(lambda f)(bv(x)) + lambda prox_(frac(1, lambda) f^ast)(bv(x) slash lambda). $

#solution[
By definition,
$ prox_(lambda f) (bv(x))=amin_(bv(z)) {1/2 norm(bv(x)-bv(z))_2^2+lambda f(bv(z))}. $

$ "Let" quad h(bv(z))=1/2 norm(bv(x)-bv(z))_2^2+lambda f(bv(z)), quad
  bv(z)^ast=prox_(lambda f) (bv(x)). $

$ ∂ h(bv(z))=bv(z)-bv(x)+lambda ∂ f(bv(z)). $

Since $bv(z)^ast=prox_(lambda f) (bv(x))$ is optimal,
$ bv(0) in ∂ h(bv(z)^ast), quad "i.e." quad bv(0) in bv(z)^ast-bv(x)+lambda ∂ f(bv(z)^ast). $

$ "So," quad (bv(x)-bv(z)^ast)/lambda in ∂ f(bv(z)^ast). $

$ "Since" quad bv(y) in ∂ f(bv(x)) <=> bv(x) in ∂ f^ast (bv(y)), $
$ "we have" quad bv(z)^ast in ∂ f^ast ((bv(x)-bv(z)^ast)/lambda). $

$ "Let" quad bv(z)^(ast prime)=(bv(x)-bv(z)^ast)/lambda. $

$ "Then" quad & bv(x)-lambda bv(z)^(ast prime) in ∂ f^ast (bv(z)^(ast prime)) \
  <=> quad & bv(0) in bv(z)^(ast prime)-bv(x)/lambda+1/lambda ∂ f^ast (bv(z)^(ast prime)). $

$ "Let" quad h'(bv(z))=1/2 norm(bv(x)/lambda-bv(z))_2^2+1/lambda f^ast (bv(z)). $
$ ∂ h'(bv(z))=bv(z)-bv(x)/lambda+1/lambda ∂ f^ast (bv(z)). $

Since $bv(0) in ∂ h'(bv(z)^(ast prime))$,
$ bv(z)^(ast prime)=amin_(bv(z)) h'(bv(z)), quad "i.e." quad
  bv(z)^(ast prime)=prox_(frac(1,lambda) f^ast) (bv(x)/lambda). $

$ "Then" quad & prox_(lambda f) (bv(x))+lambda prox_(frac(1,lambda) f^ast) (bv(x)/lambda) \
  = quad & bv(z)^ast+lambda bv(z)^(ast prime) \
  = quad & bv(z)^ast+lambda (bv(x)-bv(z)^ast)/lambda=bv(x). quad quad square.stroked $
]

#pagebreak()

= Problem 3.

In this problem, we study a stochastic gradient method with a projection step.
Let $F: RR^d -> RR$ be differentiable and $mu$-strongly convex, and let $cal(C)$ be a closed, convex set.
Consider the projected stochastic gradient method
$ bv(x)_(t+1) = cal(P)_(cal(C)) (bv(x)_t - eta_t G(bv(x)_t)), $
where $G(bv(x)_t)$ is an unbiased estimate of $nabla F(bv(x)_t)$.
Assume that the randomness in $G(bv(x)_t)$ is independent of all past randomness in the algorithm.
Letting $bv(x)^ast = arg min_(bv(x) in cal(C)) F(bv(x))$, prove that the iterates satisfy the bound
$ bb(E)[norm(bv(x)_(t+1) - bv(x)^ast)_2^2] <= (1 - 2 eta_t mu) bb(E)[norm(bv(x)_t - bv(x)^ast)_2^2] + eta_t^2 B^2 $
where $B^2 = sup_(bv(x) in cal(C)) bb(E) norm(G(bv(x)))_2^2$.

#solution[
#set par(leading: 1.12em, spacing: 1.5em)
#show math.equation.where(block: true): set block(above: 1.32em, below: 1.32em)
$ & norm(bv(x)_(t+1)-bv(x)^ast)_2^2 \
  = & norm(proj (bv(x)_t-eta_t G(bv(x)_t))-bv(x)^ast)_2^2 \
  = & norm(proj (bv(x)_t-eta_t G(bv(x)_t))-proj (bv(x)^ast))_2^2
    quad "since" bv(x)^ast in cal(C) => proj (bv(x)^ast)=bv(x)^ast \
  <= & norm(bv(x)_t-eta_t G(bv(x)_t)-bv(x)^ast)_2^2 quad "by the nonexpansiveness of projection" \
  = & norm((bv(x)_t-bv(x)^ast)-eta_t G(bv(x)_t))_2^2 \
  = & norm(bv(x)_t-bv(x)^ast)_2^2 - 2 eta_t ⟨bv(x)_t-bv(x)^ast,G(bv(x)_t)⟩ + eta_t^2 norm(G(bv(x)_t))_2^2. $

Let $bb(E)_t [dot.c]=bb(E)[dot.c ∣ xi_0,dots.c,xi_(t-1)]$.

Then $bb(E)_t [norm(bv(x)_t-bv(x)^ast)_2^2]=norm(bv(x)_t-bv(x)^ast)_2^2$, #h(1em)
$bb(E)_t [G(bv(x)_t)]=nabla F(bv(x)_t)$.

By definition of $B^2$, #h(0.5em) $B^2>=bb(E)_t [norm(G(bv(x)_t))_2^2]$.

$ bb(E)_t [norm(bv(x)_(t+1)-bv(x)^ast)_2^2]
  &<= bb(E)_t [norm(bv(x)_t-bv(x)^ast)_2^2] - 2 eta_t bb(E)_t [⟨bv(x)_t-bv(x)^ast,G(bv(x)_t)⟩] + eta_t^2 bb(E)_t [norm(G(bv(x)_t))_2^2] \
  &= norm(bv(x)_t-bv(x)^ast)_2^2 - 2 eta_t ⟨bv(x)_t-bv(x)^ast,bb(E)_t [G(bv(x)_t)]⟩ + eta_t^2 bb(E)_t [norm(G(bv(x)_t))_2^2] \
  &= norm(bv(x)_t-bv(x)^ast)_2^2 - 2 eta_t ⟨bv(x)_t-bv(x)^ast,nabla F(bv(x)_t)⟩ + eta_t^2 bb(E)_t [norm(G(bv(x)_t))_2^2] \
  &<= norm(bv(x)_t-bv(x)^ast)_2^2 - 2 eta_t ⟨bv(x)_t-bv(x)^ast,nabla F(bv(x)_t)⟩ + eta_t^2 B^2. $

Since $F$ is $mu$-strongly convex,
$ ⟨nabla F(bv(x))-nabla F(bv(y)),bv(x)-bv(y)⟩ >= mu norm(bv(x)-bv(y))_2^2. $

Setting $bv(x)=bv(x)_t$, $bv(y)=bv(x)^ast$, we have
$ ⟨nabla F(bv(x)_t)-nabla F(bv(x)^ast),bv(x)_t-bv(x)^ast⟩>=mu norm(bv(x)_t-bv(x)^ast)_2^2. $

$ "That is," quad ⟨nabla F(bv(x)_t),bv(x)_t-bv(x)^ast⟩
  >= mu norm(bv(x)_t-bv(x)^ast)_2^2+⟨nabla F(bv(x)^ast),bv(x)_t-bv(x)^ast⟩. $

Since $bv(x)^ast=amin_(bv(x) in cal(C)) F(bv(x))$,
$ forall bv(z) in cal(C), quad ⟨-nabla F(bv(x)^ast),bv(z)-bv(x)^ast⟩<=0. $

Setting $bv(z)=bv(x)_t$, we have
$ & #step-label[] ⟨-nabla F(bv(x)^ast),bv(x)_t-bv(x)^ast⟩<=0, \
  & #step-label[i.e.] ⟨nabla F(bv(x)^ast),bv(x)_t-bv(x)^ast⟩>=0. $

Then
$ ⟨nabla F(bv(x)_t),bv(x)_t-bv(x)^ast⟩
  &>= mu norm(bv(x)_t-bv(x)^ast)_2^2+⟨nabla F(bv(x)^ast),bv(x)_t-bv(x)^ast⟩ \
  &>= mu norm(bv(x)_t-bv(x)^ast)_2^2. $

Then
$ bb(E)_t [norm(bv(x)_(t+1)-bv(x)^ast)_2^2]
  &<= norm(bv(x)_t-bv(x)^ast)_2^2-2 eta_t ⟨bv(x)_t-bv(x)^ast,nabla F(bv(x)_t)⟩+eta_t^2 B^2 \
  &<= norm(bv(x)_t-bv(x)^ast)_2^2-2 mu eta_t norm(bv(x)_t-bv(x)^ast)_2^2+eta_t^2 B^2 \
  &= (1-2 mu eta_t) norm(bv(x)_t-bv(x)^ast)_2^2+eta_t^2 B^2. $

$ bb(E)[bb(E)_t [norm(bv(x)_(t+1)-bv(x)^ast)_2^2]]
  <= (1-2 mu eta_t) bb(E)[norm(bv(x)_t-bv(x)^ast)_2^2]+eta_t^2 B^2. $

$ "That is," quad bb(E)[norm(bv(x)_(t+1)-bv(x)^ast)_2^2]
  <= (1-2 mu eta_t) bb(E)[norm(bv(x)_t-bv(x)^ast)_2^2]+eta_t^2 B^2. quad square.stroked $
]

#pagebreak()

= Problem 4.

Let $F(bv(x)) = 1/n sum_(i=1)^n f_i (bv(x))$, where $f_i (bv(x))$ is differentiable and $L$-smooth.
Suppose $j$ is uniformly sampled from ${1, 2, dots.c, n}$. Show that
// The original has an extra closing parenthesis after ∇F(x).
$ bb(E)[norm(nabla f_j (bv(x)))_2^2] <= L^2 bb(E)[norm(bv(x) - bv(x)^ast)_2^2] + bb(E)[norm(nabla f_j (bv(x)) - nabla F(bv(x)))_2^2] $
where $bv(x)^ast$ is a minimizer of $F(bv(x))$.

#solution[
Since $f_i (bv(x))$ is $L$-smooth, we have
$ norm(nabla F(bv(x))-nabla F(bv(y)))_2
  &= norm(1/n sum_(i=1)^n (nabla f_i (bv(x))-nabla f_i (bv(y))))_2 \
  &<= 1/n sum_(i=1)^n norm(nabla f_i (bv(x))-nabla f_i (bv(y)))_2 \
  &<= 1/n sum_(i=1)^n L norm(bv(x)-bv(y))_2 \
  &= L norm(bv(x)-bv(y))_2. $

So $F(bv(x))$ is also $L$-smooth.

$ & #step-label[Then] norm(nabla F(bv(x))-nabla F(bv(x)^ast))_2 <= L norm(bv(x)-bv(x)^ast)_2, \
  & #step-label[and] nabla F(bv(x)^ast)=bv(0) quad "since" bv(x)^ast "is a minimizer." \
  & #step-label[Then] norm(nabla F(bv(x)))_2 <= L norm(bv(x)-bv(x)^ast)_2. $

Since $bb(E)_j [nabla f_j (bv(x))]=nabla F(bv(x))$,
$ bb(E)_j [norm(nabla f_j (bv(x))-nabla F(bv(x)))_2^2]
  = bb(E)_j [norm(nabla f_j (bv(x))-bb(E)_j [nabla f_j (bv(x))])_2^2] $
is the variance of $nabla f_j (bv(x))$.

$ "Then" quad bb(E)_j [norm(nabla f_j (bv(x))-nabla F(bv(x)))_2^2]
  &= bb(E)_j [norm(nabla f_j (bv(x)))_2^2]-norm(bb(E)_j [nabla f_j (bv(x))])_2^2 \
  &= bb(E)_j [norm(nabla f_j (bv(x)))_2^2]-norm(nabla F(bv(x)))_2^2 $
$ "by" quad op("Var")(X)=bb(E)[norm(X)_2^2]-norm(bb(E)[X])_2^2. $

$ "That is," quad bb(E)_j [norm(nabla f_j (bv(x)))_2^2]
  &= norm(nabla F(bv(x)))_2^2+bb(E)_j [norm(nabla f_j (bv(x))-nabla F(bv(x)))_2^2] \
  &<= L^2 norm(bv(x)-bv(x)^ast)_2^2+bb(E)_j [norm(nabla f_j (bv(x))-nabla F(bv(x)))_2^2]. $

$ bb(E)[bb(E)_j [norm(nabla f_j (bv(x)))_2^2]]
  &= bb(E)[norm(nabla f_j (bv(x)))_2^2] \
  &<= L^2 bb(E)[norm(bv(x)-bv(x)^ast)_2^2]+bb(E)[norm(nabla f_j (bv(x))-nabla F(bv(x)))_2^2]. quad square.stroked $
]

#pagebreak()

= AI Usage

#enum(numbering: "1.", spacing: 0.65em,
  [I used AI to #underline[extract the questions], #underline[transcribe my handwritten solutions], and format the proofs in LaTeX.],
  [I referred to the approaches and solutions provided by AI for #underline[Problems~1(c), 1(d), and~3].],
)
