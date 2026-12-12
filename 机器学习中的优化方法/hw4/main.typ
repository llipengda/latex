#set document(title: "Homework 4")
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

#let solution(body, indent: 1.7em) = {
  set par(justify: false)
  show math.equation.where(block: true): set align(left)
  show math.equation.where(block: true): set block(inset: (left: indent))
  body
}

#let tagged(tag, body) = {
  set math.equation(
    numbering: (..) => box(width: 1.8em, align(left, tag)),
    number-align: end + bottom,
  )
  body
}

#align(center)[
  #text(size: 20pt)[Homework 4]

  李鹏达 51295902062
]

= Problem 1.

Compute the subdifferentials of the following functions

#part[a]$f(bv(x)) = norm(bv(x))_2$

#solution(indent: 0pt)[
When $bv(x) != bv(0)$, $f(bv(x))$ is differentiable.
$ #step-label[So] ∂ f(bv(x)) = {nabla f(bv(x))} = {bv(x)/norm(bv(x))_2} $

$ & "When" bv(x) = bv(0), && forall bv(y), \
  & #step-label[] bv(g) in ∂ f(bv(0)) & <=> & f(bv(y)) >= f(bv(0)) + ⟨bv(g),bv(y)-bv(0)⟩ \
  &                            & <=> & norm(bv(y))_2 >= ⟨bv(g),bv(y)⟩ $

Take $bv(g) = bv(y)$, we have
$ #step-label[] norm(bv(g))_2     &>= norm(bv(g))_2^2 \
  #step-label[then] norm(bv(g))_2 &<= 1 $

If $norm(bv(g))_2 <= 1$,
$ #step-label[] ⟨bv(g),bv(y)⟩ <= norm(bv(g))_2 norm(bv(y))_2 <= norm(bv(y))_2. $

$ & #step-label[Hence,] norm(bv(y))_2 >= ⟨bv(g),bv(y)⟩ <=> norm(bv(g))_2 <= 1 \
  & #step-label[so,] ∂ f(bv(x)) = {bv(g) in RR^n : norm(bv(g))_2 <= 1}. $

$ #step-label[] ∂ f(bv(x)) = cases(
  {bv(x)/norm(bv(x))_2}\, & quad bv(x) != bv(0),
  {bv(g) in RR^n : norm(bv(g))_2 <= 1}\, & quad bv(x) = bv(0).,
) $
]

#pagebreak()

#part[b]Given a closed convex set $cal(C)$, define
#solution[
$ f(bv(x)) = cases(
  0 & quad "if" bv(x) in cal(C),
  +infinity & quad "otherwise.",
) $

$op("dom") f = C.$

For $forall bv(x) in C,$
$ &              &     & forall bv(y), \
  & bv(g) in ∂ f(bv(x)) & <=> & f(bv(y)) >= f(bv(x)) + ⟨bv(g),bv(y)-bv(x)⟩ \
  &             & <=> & 0 >= 0 + ⟨bv(g),bv(y)-bv(x)⟩ $

Hence,
$ ∂ f(bv(x)) = cases(
  {bv(g) : forall bv(y) in C\, ⟨bv(g),bv(y)-bv(x)⟩ <= 0}\, & quad bv(x) in C\,,
  ∅\, & quad bv(x) in.not C.,
) $
]

#pagebreak()

= Problem 2.

If function $f$ is convex, Show that $∂ f(bv(x)) != ∅$ for all
$bv(x) in op("int")(italic("dom") f)$.

#solution[
Let $op("epi") f = {(bv(y),u) : f(bv(y)) <= u}$

Since $f$ is convex, $op("epi") f$ is a convex set.

$(bv(x),f(bv(x)))$ is a boundary point of $op("epi") f$.

Then by supporting hyperplane theorem,
$ & #step-label[] exists (bv(a),b) != (bv(0),0). quad forall (bv(y),u) in op("epi") f \
  & #step-label[] vec(bv(a),b)^T vec(bv(y),u) <= vec(bv(a),b)^T vec(bv(x),f(bv(x))) \
  & #step-label[$<=>$] bv(a)^T bv(y) + b u <= bv(a)^T bv(x) + b f(bv(x)) \
  & #step-label[$<=>$] ⟨bv(a),bv(y)-bv(x)⟩ + b(u-f(bv(x))) <= 0. $

Take $(bv(y),u) = (bv(x),f(bv(x))+1) in op("epi") f.$
$ "we have" quad & ⟨bv(a),bv(y)-bv(y)⟩ + b(f(bv(x))+1-f(bv(x))) \
                 &= b <= 0. $

Suppose $b=0$, then $bv(a) != bv(0)$.

#h(2em) Take $(bv(y),u)=(bv(y),f(bv(y))).$

#h(4em) Then, $⟨bv(a),bv(y)-bv(x)⟩ <= 0$

Choose a small enough $delta > 0$ that $bv(y)=bv(x)+delta bv(a) in B_(epsilon)(bv(x)).$

#h(2em) Then $⟨bv(a),bv(y)-bv(x)⟩ = ⟨bv(a),delta bv(a)⟩ = delta norm(bv(a))_2^2 > 0.$

#h(5em) That’s a contradiction. #h(2em) So $b != 0 => b < 0.$

$ "Take" u=f(bv(y)). quad "then" & quad ⟨bv(a),bv(y)-bv(x)⟩ + b(f(bv(y))-f(bv(x))) <= 0. \
                          <=> & quad f(bv(y)) >= f(bv(x)) + ⟨bv(a)/(-b),bv(y)-bv(x)⟩ <=> bv(g) = bv(a)/(-b) in ∂ f(bv(x)) $
]

#pagebreak()

= Problem 3.

If function $f$ is $mu$-strongly convex, and $bv(g)$ is a subgradient of $f$
at $bv(x)$. Show that for any $bv(y) in italic("dom") f$,
$ f(bv(y)) >= f(bv(x)) + ⟨bv(g), bv(y) - bv(x)⟩ + mu/2 norm(bv(y) - bv(x))_2^2. $

#solution[
Let $h(bv(x)) = f(bv(x)) - mu/2 norm(bv(x))_2^2.$

since $f$ is $mu$-strongly convex, $h(bv(x))$ is convex.

$ ∂ h(bv(x)) = ∂ f(bv(x)) - & ∂ lr((mu/2 norm(bv(x))_2^2)) \
                    & ∂ lr((mu/2 norm(bv(x))_2^2)) = {mu bv(x)} $

because $bv(g) in ∂ f(bv(x))$, #h(1em) $underline(bv(g)-mu bv(x) in ∂ h(bv(x)))$.

$ & #step-label[Then] h(bv(y)) >= h(bv(x)) + ⟨bv(g)-mu bv(x),bv(y)-bv(x)⟩ \
  & #step-label[$<=>$] f(bv(y))-mu/2 norm(bv(y))_2^2 >= f(bv(x))-mu/2 norm(bv(x))_2^2 + ⟨bv(g),bv(y)-bv(x)⟩ - mu ⟨bv(x),bv(y)-bv(x)⟩ $
$ #step-label[$<=>$] f(bv(y)) &>= f(bv(x)) + mu/2 lr((norm(bv(y))_2^2 - norm(bv(x))_2^2 - 2⟨bv(x),bv(y)-bv(x)⟩)) + ⟨bv(g),bv(y)-bv(x)⟩ \
                          &= f(bv(x)) + ⟨bv(g),bv(y)-bv(x)⟩ + mu/2 norm(bv(y)-bv(x))_2^2 $
]

#pagebreak()

= Problem 4.

Suppose $f$ is convex and $G$-Lipschitz continuous over the constraint
$cal(C)$, which is bounded and convex with diameter $D > 0$. If we run
projected subgradient descent method for $T$ rounds with
$eta_t = D/(G sqrt(T))$, then we have
$ f(overline(bv(x))_t) - f^* <= (D G)/sqrt(T), $
where $overline(bv(x))_t = 1/T sum_(t=1)^T bv(x)_t$.

#solution[
Since $f$ is $G$-Lipschitz continuous. let $bv(g) in ∂ f$
$ norm(bv(g)_t)_2 <= G. $

By the projected subgradient update rule,
$ & #step-label[] norm(bv(x)_(t+1)-bv(x)^*)_2^2 <= norm(bv(x)_t-bv(x)^*)_2^2 - 2 eta_t (f(bv(x)_t)-f^*) + eta_t^2 norm(bv(g)_t)_2^2 \
  & #step-label[$<=>$] 2 eta_t (f(bv(x)_t)-f^*) <= norm(bv(x)_t-bv(x)^*)_2^2 - norm(bv(x)_(t+1)-bv(x)^*)_2^2 + eta_t^2 norm(bv(g)_t)_2^2 \
  & #step-label[] "since" norm(bv(g)_t)_2 <= G, \
  & #step-label[] 2 eta_t (f(bv(x)_t)-f^*) <= norm(bv(x)_t-bv(x)^*)_2^2 - norm(bv(x)_(t+1)-bv(x)^*)_2^2 + eta_t^2 G^2 $

Sum over $t=1 dots T$, we have
$ 2 eta sum_(t=1)^T (f(bv(x)_t)-f^*) &<= mat(
  delim: #none, align: #left, column-gap: #0.3em, row-gap: #0.25em,
  norm(bv(x)_1-bv(x)^*)_2^2, -, norm(bv(x)_2-bv(x)^*)_2^2, +, eta^2 G^2 +;
  norm(bv(x)_2-bv(x)^*)_2^2, -, norm(bv(x)_3-bv(x)^*)_2^2, +, eta^2 G^2 +;
  dots +, , , , ;
  norm(bv(x)_T-bv(x)^*)_2^2, -, norm(bv(x)_(T+1)-bv(x)^*)_2^2, +, eta^2 G^2.
) \
  &= norm(bv(x)_1-bv(x)^*)_2^2 - norm(bv(x)_(T+1)-bv(x)^*)_2^2 + T eta^2 G^2. \
  &<= norm(bv(x)_1-bv(x)^*)_2^2 + T eta^2 G^2. $

Since diameter of $cal(C)$ is $D$.
$ norm(bv(x)_1-bv(x)^*)_2^2 <= D^2. $
$ "Then"   & quad & 2 eta sum_(t=1)^T (f(bv(x)_t)-f^*) &<= D^2 + T eta^2 G^2. \
           &      & 1/T sum_(t=1)^T (f(bv(x)_t)-f^*)   &<= D^2/(2 eta T) + (eta G^2)/2 = (D G)/(2 sqrt(T)) + (D G)/(2 sqrt(T)) = (D G)/sqrt(T). \
  "Hence," &      & f(overline(bv(x))_t)-f^*           &<= 1/T sum_(t=1)^T (f(bv(x)_t)-f^*) <= (D G)/sqrt(T) $
]

#pagebreak()

= Problem 5.

Let $f$ be $mu$-strongly convex and $G$-Lipschitz continuous over the
constraint $cal(C)$. \
Let $eta_t = 2/(mu (t + 1))$ and
$overline(bv(x))_t = sum_(k=1)^t (2k)/(t(t + 1)) bv(x)_k$. Prove that the
projected subgradient descent obeys

#part[a]$display(f(overline(bv(x))_t) - f^* <= (2G^2)/(mu (t + 1)))$;

#solution[
#show math.equation.where(block: true): set block(above: 0.65em, below: 0.65em)
By Problem 3,
#tagged[(1)][
  $ & #step-label[] f^* >= f(bv(x)_t) + ⟨bv(g)_t,bv(x)-bv(x)_t⟩ + mu/2 norm(bv(x)^*-bv(x)_t)_2^2. \
    & #step-label[$<=>$] f(bv(x)_t)-f^* <= ⟨bv(g)_t,bv(x)_t-bv(x)^*⟩ - mu/2 norm(bv(x)_t-bv(x)^*)_2^2 $
]

By the nonexpansiveness of projection,
$ #step-label[] norm(bv(x)_(t+1)-bv(x)^*)_2 &= norm(P_(C)(bv(x)_t-eta_t bv(g)_t)-P_(C)(bv(x)^*))_2 <= norm(bv(x)_t-eta_t bv(g)_t-bv(x)^*)_2. \
  #step-label[$=>$] norm(bv(x)_(t+1)-bv(x)^*)_2^2 &<= norm(bv(x)_t-bv(x)^*-eta_t bv(g)_t)_2^2 = norm(bv(x)_t-bv(x)^*)_2^2 + eta_t^2 norm(bv(g)_t)^2 - 2 eta_t ⟨bv(g)_t,bv(x)_t-bv(x)^*⟩ $

since $f$ is $G$-Lipschitz smoothness.
$ norm(bv(g)_t)_2 < G. $

#tagged[(2)][
  $ & #step-label[Then] norm(bv(x)_(t+1)-bv(x)^*)_2^2 <= norm(bv(x)_t-bv(x)^*)_2^2 - 2 eta_t ⟨bv(g)_t,bv(x)_t-bv(x)^*⟩ + eta_t^2 G^2. \
    & #step-label[$<=>$] ⟨bv(g)_t,bv(x)_t-bv(x)^*⟩ <= 1/(2 eta_t) lr((norm(bv(x)_t-bv(x)^*)_2^2 - norm(bv(x)_(t+1)-bv(x)^*)_2^2)) + (eta_t G^2)/2 $
]

Combine (1) & (2),
#tagged[(3).][
  $ f(bv(x)_t)-f^* &<= lr((1/(2 eta_t)-mu/2)) norm(bv(x)_t-bv(x)^*)_2^2 - 1/(2 eta_t) norm(bv(x)_(t+1)-bv(x)^*)_2^2 + (eta_t G^2)/2. \
               &= mu/4 lr(((t-1) norm(bv(x)_t-bv(x)^*)_2^2 - (t+1) norm(bv(x)_(t+1)-bv(x)^*)_2^2)) + G^2/(mu(t+1)) $
]

Then
#tagged[(4).][
  $ t(f(bv(x)_t)-f^*) <= mu/4 lr((t(t-1) norm(bv(x)_t-bv(x)^*)_2^2 - t(t+1) norm(bv(x)_(t+1)-bv(x)^*)_2^2)) + (G^2 t)/(mu(t+1)) $
]

Sum (4) over $t=1 dots T$.
$ sum_(t=1)^T t(f(bv(x)_t)-f^*) &<= mu/4 mat(
  delim: "[", align: #left, column-gap: #0.4em, row-gap: #0.15em,
  0, -, cancel(2 norm(bv(x)_2-bv(x)^*)_2^2) +;
  cancel(2 norm(bv(x)_2-bv(x)^*)_2^2), -, cancel(6 norm(bv(x)_3-bv(x)^*)_2^2) +;
  cancel(6 norm(bv(x)_3-bv(x)^*)_2^2), -, cancel(12 norm(bv(x)_4-bv(x)^*)_2^2) +;
  dots +, , ;
  cancel(T(T-1) norm(bv(x)_T-bv(x)^*)_2^2), -, T(T+1) norm(bv(x)_(T+1)-bv(x)^*)_2^2
) + G^2/mu sum_(t=1)^T t/(t+1) \
  &= mu/4 lr((-T(T+1) norm(bv(x)_(T+1)-bv(x)^*)^2)) + G^2/mu sum_(t=1)^T t/(t+1) \
  &<= (G^2 T)/mu. quad "i.e." quad sum_(k=1)^t k(f(bv(x)_k)-f^*) <= (G^2 t)/mu. $

$ f(overline(bv(x))_t)-f^* &<= 2/(t(t+1)) sum_(k=1)^t k(f(bv(x)_k)-f^*) \
                       &<= 2/(t(t+1)) dot (G^2 t)/mu = (2G^2)/(mu(t+1)). $
]

#pagebreak()

#part[b]$display(norm(overline(bv(x))_t - bv(x)^*)_2 <= (2G)/(mu sqrt(t + 1)))$.

#solution[
Since $f$ is $mu$-strongly convex.
$ h(bv(x))=f(bv(x))-mu/2 norm(bv(x))_2^2 quad "is convex" $

then $forall theta$, $0 < theta < 1$,
$ h(theta bv(x) + (1-theta)bv(y)) <= theta h(bv(x)) + (1-theta)h(bv(y)). $

Take $bv(x)=overline(bv(x))_t$, $bv(y)=bv(x)^*.$

then.
$ & #step-label[] f(theta overline(bv(x))_t + (1-theta)bv(x)^*) - mu/2 norm(theta overline(bv(x))_t + (1-theta)bv(x)^*)_2^2 \
  & #step-label[$<=$] theta f(overline(bv(x))_t) - mu/2 theta norm(overline(bv(x))_t)_2^2 + (1-theta)f(bv(x)^*) - mu/2 (1-theta) norm(bv(x)^*)_2^2. \
  & #step-label[$<=>$] f(theta overline(bv(x))_t + (1-theta)bv(x)^*) <= theta f(overline(bv(x))_t) + (1-theta)f(bv(x)^*) - mu/2 theta(1-theta) norm(overline(bv(x))_t-bv(x)^*)_2^2 $

since $bv(x)^*$ is a minimizer.
$ & #step-label[] f^* = f(bv(x)^*) <= f(theta overline(bv(x))_t + (1-theta)bv(x)^*) <= theta f(overline(bv(x))_t) + (1-theta)f(bv(x)^*) - mu/2 theta(1-theta) norm(overline(bv(x))_t-bv(x)^*)_2^2. \
  & #step-label[$<=>$] f(overline(bv(x))_t)-f^* >= mu/2 (1-theta) norm(overline(bv(x))_t-bv(x)^*)_2^2 $

#tagged[($ast$)][
  $ "when" theta -> 0^+, quad f(overline(bv(x))_t)-f^* >= mu/2 norm(bv(x)_t-bv(x)^*)_2^2. $
]

$ #step-label[Then] norm(bv(x)_t-bv(x)^*)_2^2 &<= 2/mu (f(overline(bv(x))_t)-f^*) <= 2/mu (2G^2)/(mu(t+1)) = (4G^2)/(mu^2(t+1)). \
  #step-label[] norm(bv(x)_t-bv(x)^*)_2       &<= (2G)/(mu sqrt(t+1)). $
]

#pagebreak()
= AI Usage

#enum(numbering: "1.", spacing: 0.65em,
  [I used AI to #underline[extract the questions], #underline[transcribe my handwritten solutions], and format the proofs in LaTeX.],
  [I asked AI for reference solutions to #underline[Problems 2 and 4], #underline[equation (4) in Problem~5(a)], and #underline[equation ($ast$) in Problem~5(b)].],
)
