#import "main-defs.typ": (
  Coker, Ext, FF, Hom, Id, Im, Ker, NN, Tor, Tr, ZZ, cor, idx, inf, rad, res,
)
#import "statements.typ": (
  corollary, exercise, lemma, proof, proposition, theorem,
)
#import "diagrams/100-related.typ": (
  exercise-ladder, extended-ladder, omega-square, pushout-a, pushout-b,
  subgroup-diamond, variety-tower,
)

= Some related theorems <ch:related>

We round off our discussion of varieties and complexity with some consequences
of the results in the previous two chapters and some other results employing
ideas from commutative algebra.

== The tensor product theorem and applications <sec:tensor-product-theorem>

#theorem[
  Let $G$ be a group, $k$ be a field of characteristic $p > 0$, and $M$ and $N$
  be finitely generated $k G$-modules.#idx(
    "tensor product theorem for varieties",
    at: <th:tensor-product>,
  ) Then
  $
    X_G (M ⊗ N) = X_G (M) ∩ X_G (N).
  $
] <th:tensor-product>

#proof(closed: false)[
  Consider the tower

  #variety-tower
  where $iota$ is induced by the diagonal homomorphism $Delta : G -> G times G$
  and $mu$ is induced by the two projections of $G times G -> G$. ($mu$ is not
  generally a homeomorphism or even one-to-one.) The composite $mu ∘ iota$ is
  the diagonal homomorphism $X_G -> X_G times X_G$, so the inverse image of
  $V times W subset.eq X_G times X_G$ is just $V ∩ W$. Since $Delta$ is a
  monomorphism, the Subgroup Theorem (Corollary~@cor:subgroup-theorem) tells us
  that
  $
    iota^(-1) (X_(G times G) (M ⊗ N)) = X_G (M ⊗ N)
  $
  where $M ⊗ N$ is considered a $k(G times G)$-module in the usual way. Hence,
  it suffices to show that
  $
    X_(G times G) (M ⊗ N) = mu^(-1) (X_G (M) times X_G (N)).
  $
  To this end, let $Omega$ be an algebraically closed extension of $k$ with
  transcendence degree at least $dim H(G times G)$, and consider the points in
  $Omega$#idx(
    "points in Ω",
    display: [points in $Omega$],
    sort: "points in omega",
  )
  $
    Omega_G = Hom_(k"-alg") (H^* (G, k), Omega)
    ≅ Hom_(k"-alg") (H(G), Omega).
  $
  Consider the map $pi : Omega_G -> X_G$ defined by $pi(phi) = Ker phi ∩ H(G)$.
  By the assumption on $Omega$, $pi$ is onto (and it is also a continuous closed
  map). Let $frak(a)_G^* (M)$ be the set of all $alpha in H^* (G, k)$ such that
  $alpha Ext_(k G)^* (M, M) = 0$ (or equivalently $alpha Id = 0$). (If $p = 2$,
  $frak(a)_G^* (M) = frak(a)_G (M)$, but for $p > 2$, $frak(a)_G^* (M)$ may
  contain elements of odd degree.) Let
  $
    Omega_G (M) & = {phi | phi(frak(a)_G^* (M)) = 0}
                  = Hom_(k"-alg") (H^* (G, k) slash frak(a)_G^* (M), Omega) \
                & quad = Hom_(k"-alg") (H(G) slash frak(a)_G (M), Omega)
                  = Hom_(k"-alg") (H(G) slash sqrt(frak(a)_G (M)), Omega).
  $
  Clearly, $Omega_G (M) = pi^(-1) (X_G (M))$.

  Let $G$ and $H$ be groups. The projections $G times H -> G$ and
  $G times H -> H$ induce a map
  $tilde(mu) : Omega_(G times H) -> Omega_G times Omega_H$ which is a bijection
  (but not a homeomorphism). For, by the Künneth Theorem,#idx("Künneth Theorem")
  we have
  $
    H^* (G times H, k) ≅ H^* (G, k) ⊗ H^* (H, k)
  $
  and $tilde(mu)$ arises from the pair of algebra homomorphisms
  $
    H^* (G, k) & -> H^* (G, k) ⊗ H^* (H, k) \
    H^* (H, k) & -> H^* (G, k) ⊗ H^* (H, k).
  $
  That $tilde(mu)$ is a bijection follows from the fact that algebra
  homomorphisms $h : H^* (G) ⊗ H^* (H) -> Omega$ are exactly the maps defined by
  $h(alpha ⊗ beta) = f(alpha) g(beta)$ for algebra homomorphisms
  $f : H^* (G) -> Omega$ and $g : H^* (H) -> Omega$. (The proof of this fact is
  a little tricky. Showing $h$ defined this way is an algebra homomorphism
  depends on the fact that elements of odd degree are sent to zero, since
  otherwise the sign introduced in the tensor product algebra would create
  difficulties.)

  Consider the commutative diagram

  #omega-square
  where $mu$ as above is induced from the projections $G times H -> G$ and
  $G times H -> H$. Let $M$ be a $k G$-module and $N$ a $k H$-module. It
  suffices to show that
  $
    X_(G times H) (M ⊗ N) = mu^(-1) (X_G (M) times X_H (N)).
  $
  Since the horizontal maps are onto, it suffices to prove the corresponding
  fact for $tilde(mu)$. However,
  $tilde(mu)^(-1) (Omega_G (M) times Omega_H (N))$ is the subset of
  $Omega_(G times H)$ on which the ideal
  $frak(a)_G^* (M) ⊗ H^* (H, k) + H^* (G, k) ⊗ frak(a)_H^* (N)$ vanishes. Hence,
  the result follows from the following lemma.
]

#lemma[
  Let $A$ and $B$ be $k$-algebras, and $M$ and $N$ modules over $A$ and $B$
  respectively. Let $m in M$ and $n in N$, and let $I$ and $J$ be their
  respective annihilators. Then $A ⊗ J + I ⊗ B$ is the annihilator in $A ⊗ B$ of
  $m ⊗ n in M ⊗ N$.
] <lem:annihilator-tensor>

#proof[
  From the exact sequences
  $
    0 -> I -> A -> A m -> 0 \
    0 -> J -> B -> B n -> 0
  $
  we obtain the exact sequence
  $
    0 -> A ⊗ J + I ⊗ B -> A ⊗ B -> A m ⊗ B n -> 0.
  $
  (See Cartan and Eilenberg (@bib:Cartan1956, Proposition~II.4.3).) This
  completes the proof of the lemma and of the theorem.

  Note that we could also have made the argument work by taking $Omega$ to be
  the algebraic closure of $k$ and using density arguments.
]

The rest of this section will be taken up with the construction of some
interesting complexes. We start with the following theorem which is implicit in
Carlson#idx("Carlson") (@bib:Carlson1984).#idx("connected varieties")

#theorem(title: [Carlson])[
  Let $G$ be a finite group, $k$ a field of characteristic $p > 0$, and
  $frak(a)$ a homogeneous ideal in $H(G)$. Then $V(frak(a)) = X_G (M)$ for an
  appropriate $k G$-module $M$.
] <th:carlson-realization>

#proof(closed: false)[
  We have $frak(a) = (alpha_1, dots, alpha_r)$ for appropriate homogeneous
  elements $alpha_i in H(G)$, and
  $V(frak(a)) = V(alpha_1) ∩ dots.c ∩ V(alpha_r)$, so by the tensor product
  theorem, it suffices to prove the theorem for a 'hypersurface' $V(alpha)$
  where $alpha$ is homogeneous of degree $n$. (For $p$ odd, $n$ will be even.)
  Let
  $
    dots.h arrow.r.long^(d_(n+1)) X_n arrow.r.long^(d_n) dots.c
    arrow.r.long X_0 arrow.r.long k -> 0
  $
  be a $k G$-projective resolution, and suppose $f : X_n -> k$ represents
  $alpha$. Let $M$ be the _pushout_ in the diagram

  #pushout-a
]

#lemma[
  With the above notation,
  $
    X_G (M) = V(alpha).
  $
] <lem:pushout-variety>

#proof[
  Since
  $
    V(alpha) = union.big_(E "elem") iota_E (V(res_E (alpha))),
  $
  it follows from Theorem~@th:alperin-avrunin-evens that it suffices to prove
  the lemma for $G = E$, an elementary abelian $p$-group. However, by our
  analysis of the rank variety#idx("rank variety") in Section~@sec:rank-variety,
  it suffices to show that $Omega_E (M)$ is the subset $V'(alpha)$ of $Omega_E$
  defined by $alpha in H(E)$ (where $Omega$ is the algebraic closure of $k$).
  Hence, by Theorem~@th:rank-variety it suffices to show that $V'(alpha)$
  consists of those lines $tilde(L)$ through the origin in $Omega_E$ such that
  $M_Omega$ is _not free_ as an $S$-module for each cyclic shifted
  subalgebra#idx("shifted subalgebra") $S$ representing $tilde(L)$. In effect,
  this reduces the problem to proving the result for $E = U$ cyclic of order $p$
  and $k$ algebraically closed. We now consider that case.

  From our discussion of minimal resolutions#idx("minimal resolution") in
  Section~@sec:minimal-resolutions we know that we have a decomposition of
  _complexes_ $X = Y ⊕ P$ where $P -> k$ is the special resolution for a cyclic
  group and $Y$ is a resolution of 0. (It follows that $Y -> 0$ has a
  contracting homotopy defined over $k U$, so at each stage $d_n Y_n$ is a
  direct summand of $Y_(n-1)$.) We leave it as an exercise for the reader to
  show in general that changing $f : X_n -> k$ by a coboundary $g d_n$, where
  $g : X_(n-1) -> k$, does not change (the isomorphism class of) the module $M$.
  It follows that we may assume $f$ is trivial on $Y_n$, and $alpha = 0$ if and
  only if $f = 0$. For such an $f$, it is not hard to check that
  $M ≅ M' ⊕ Y_(n-1) slash d_n Y_n$ where $M'$ is taken to be the pushout in the
  diagram

  #pushout-b
  Here, $f'$ is the restriction of $f$ to the summand $P_n = k U$, and for
  $p > 2$ and $n$ even, the boundary $P_n -> P_(n-1)$ is the trace map
  $k U arrow.r.long^T k U$. (For $p = 2$, $T = 1 + u = u - 1$, so the parity of
  $n$ does not matter.) Since $Y_(n-1) slash d_n Y_n$ is free, it suffices to
  show that $f' = 0$ if and only if $M'$ is not $k U$-free. If $f' = 0$, then it
  is easy to see that $k$ is a direct summand of $M'$ whence it is not free. If
  $f' != 0$, then define $i : k -> k U$ by $i(1) = T$ and $j : k U -> k U$ as
  $f'(1) Id$. We can easily check that these maps present $k U$ as the required
  pushout $M'$.

  This completes the proof of the lemma and of the theorem.
]

#exercise[
  + With $X -> k$ a projective resolution as above, suppose

    #exercise-ladder
    commutes and has exact rows, and $f$ is a cocycle. Show that the relevant
    part of the diagram presents $M$ as a pushout.#idx("pushout")
  + Suppose $alpha_1$ and $alpha_2$ are homogeneous elements in $H(G)$.
    Construct pushouts $M_1$ and $M_2$ for $alpha_1$ and $alpha_2$ as above
    using the resolution $X -> k$, and construct $M$ for $alpha_1 alpha_2$ using
    the resolution $X ⊗ X -> k$. Show that there is an epimorphism
    $M -> M_1 ⊕ M_2$.
] <exc:pushout>

The following constructions are due to Benson#idx("Benson") and Carlson#idx(
  "Carlson",
) (@bib:Benson1987).

It is not hard to check that the pushout diagram discussed above may be extended
to a diagram

#extended-ladder
where the bottom row is also exact. (In fact, it represents the cohomology class
$alpha$ according to the Yoneda definition of $Ext_(k G)^n (k, k)$.) Choose
homogeneous elements $alpha_i in H(G)$ of degrees $n_i$ such that $H(G)$ is a
finite (integral) extension of $k[alpha_1, dots, alpha_d]$. Then the radical of
the ideal $(alpha_1, alpha_2, dots, alpha_d)$ is the ideal $H(G)^+$ of elements
of positive degree. For the latter ideal is maximal, and any homogeneous element
$xi$ in it satisfies a homogeneous polynomial equation of the form
$
  xi^r + f_1 (alpha_1, dots, alpha_d) xi^(r-1) + dots.c
  + f_r (alpha_1, dots, alpha_d) = 0
$
with coefficients in $(alpha_1, dots, alpha_d)$.

Each $alpha_i$ defines a complex as above, and we let $Y(i)$ denote the complex
$
  dots.c -> 0 -> M(i) -> X_(n_i - 2) -> dots.c -> X_1 -> X_0 -> 0 -> dots.h
$
where we leave off the $k$'s on either end and extend by 0’s in both directions.
Note that
$
  H_r (Y(i)) = cases(
    k & "for" r = 0\, n_i - 1,
    0 & "otherwise."
  )
$
Form the complex
$
  Y = Y(1) ⊗ Y(2) ⊗ dots.c ⊗ Y(d).
$
By the Künneth Theorem, it follows that $H_r (Y)$ is either trivial or a direct
sum of copies of $k$ with $H_r (Y) = k$ for $r = 0$ (the lowest non-trivial
degree) and $r = sum_i n_i - d$ (the highest nontrivial degree). In particular,
$G$ acts _trivially_ on $H_r (Y)$ for each $r$.

#lemma[
  With the above notation, each constituent $Y_r$ of the complex $Y$ is
  projective.
] <lem:y-projective>

#proof[
  With the exception of the highest degree $r = sum_i n_i - d$, each $Y_r$ is a
  sum of tensor products $Y_(r_1) (1) ⊗ dots.c ⊗ Y_(r_d) (d)$, at least one
  constituent $Y_(r_i) (i)$ of which is projective. It follows as in
  Section~@sec:variety-module that each such term is projective. For the highest
  degree term, we have
  $
    X_G (Y_r) & = X_G (M(1) ⊗ dots.c ⊗ M(d)) \
              & = X_G (M(1)) ∩ dots.c ∩ X_G (M(d)) \
              & = V(alpha_1) ∩ dots.c ∩ V(alpha_d) = V(alpha_1, dots, alpha_d)
  $
  which, by the choice of the $alpha_i$, is ${0}$. It follows that $Y_r$ is
  projective as claimed.
]

Using the above complex, we may prove a special case of a theorem of
Carlson#idx("Carlson").

#theorem[
  Let $G$ be a finite group, $k$ a field of characteristic $p > 0$, and $M$ and
  $N$ finitely generated $k G$-modules. If $Ext_(k G)^n (M, N) != 0$ for at
  least one $n > 0$, then $Ext_(k G)^n (M, N) != 0$ for infinitely many $n > 0$.
] <th:carlson-ext-infinite>

#proof[
  Let $Y$ be the complex constructed above and call its highest non-trivial
  degree $r_1$. Let $N -> Q$ be a $k G$-injective resolution, and consider the
  double complex $A = Hom_(k G) (Y ⊗ M, Q)$. As usual, there are two spectral
  sequences associated with $A$. If we take cohomology with respect to the first
  variable, use the fact that $Hom_(k G) (-, Q)$ is exact, and then take
  cohomology with respect to the second variable, we obtain
  $
    E_2^(r,s) = Ext_(k G)^s (H_r (Y) ⊗ M, N).
  $
  If we reverse the order and use the fact that $Y$, and hence $Y ⊗ M$, is
  $k G$-projective, we obtain instead
  $
    H^r (Ext_(k G)^s (Y ⊗ M, N)) = cases(
      0 "for" s > 0,
      H^r (Hom_(k G) (Y ⊗ M, N)) "for" s = 0
    )
  $
  for the $E_2$ term. Clearly, the second spectral sequence collapses, from
  which we may conclude that the total cohomology $H^n (A)$ vanishes for
  $n > r_1$.

  Consider instead the first spectral sequence. Since $H_r (Y)$ is a direct sum
  of copies of $k$ with $G$ acting trivially, it follows that $H_r (Y) ⊗ M$ is a
  direct sum of copies of $M$. Hence, $E_2^(r,s) = Ext^s (H_r (Y) ⊗ M, N)$ is
  just a direct sum of copies of $Ext_(k G)^s (M, N)$. Also, since
  $H_(r_1) (Y) = k$, we have in the highest degree
  $E_2^(r_1,s) = Ext_(k G)^s (M, N)$. If $Ext_(k G)^(s_1) (M, N) != 0$ but
  $Ext_(k G)^s (M, N) = 0$ for $s > s_1$, there would be no way to kill off the
  corner $E_2^(r_1,s_1)$ in the spectral sequence, so it would follow that
  $H^n (A) != 0$ for $n = r_1 + s_1 > r_1$.
]

An analogue of the complex used in the above proof may also be constructed over
$ZZ$. (See Benson and Carlson (@bib:Benson1987, @bib:Benson1994).) The argument
then works just as well provided $M$ is $ZZ$-free. However, by dimension
shifting, it is then possible to derive the result for any finitely generated
modules.

#exercise[
  Generalize the above argument to show that there cannot be gaps in
  $Ext_(k G)^s (M, N)$ of size larger than $r_1$ unless it vanishes for all
  $s > 0$.
] <exc:ext-gaps>

Benson and Carlson (@bib:Benson1987) discuss another variation of their
construction which has some useful consequences. To describe it, fix
$alpha in H(G)$, and construct as above an exact sequence
$
  0 -> k -> M -> X_(n-2) -> dots.c -> X_0 -> k -> 0
$
where $X_G (M) = V(alpha)$ and each $X_i$ is projective. We may compose this
sequence with itself repeatedly to obtain a complex
$
  dots.c -> X_0 -> M -> X_(n-2) -> dots.c -> X_0 -> M
  -> dots.c -> X_0 -> k -> 0.
$
This provides an acyclic complex over $k$, which we denote $W -> k$, which is
_periodic_#idx("periodic resolution") of period $n = deg alpha$. All the
components $W_i$ are projective except for $i = k n - 1$ in which case we have
$M$. Suppose now that $N$ is a finitely generated $k G$-module of complexity
$d$. Then as above we may choose $alpha_1, alpha_2, dots, alpha_d$ such that
$H(G) slash frak(a)_G (N)$ is integral over the subalgebra generated by the
images of the $alpha_i$. It follows that the radical of
$(alpha_1, dots, alpha_d) + frak(a)_G (N)$ is the ideal of elements of positive
degree. Thus,
$
  V(alpha_1, dots, alpha_d) ∩ X_G (N) = {0}.
$
Choose as previously a complex over $k$, $W(i) -> k$, for each $alpha_i$,
$i = 1, dots, d$. Then
$
  U = W(1) ⊗ W(2) ⊗ dots.c ⊗ W(d) ⊗ N -> k ⊗ dots.c ⊗ k ⊗ N = N
$
is an acyclic complex over $N$, and since
$
  X_G (M(1) ⊗ dots.c ⊗ M(d) ⊗ N)
  = X_G (M(1)) ∩ dots.c ∩ X_G (M(d)) ∩ X_G (N) & \
  = V(alpha_1, dots, alpha_d) ∩ X_G (N) = {0}, &
$
it follows as above that $U -> N$ is a projective resolution of $N$. $U$ is
'$d$-tuply periodic'#idx("multiply periodic resolution")#idx(
  "resolution, multiply periodic",
) in the sense that it is a tensor product with $N$ of $d$ complexes, each of
which is periodic.

It follows from the above construction that a non-projective module $N$ has
complexity 1 if and only if it has a periodic projective resolution, as proved
in Proposition~@prop:complexity-one. It is interesting to note that Alperin#idx(
  "Alperin",
) invented the concept of complexity#idx("complexity") in order to generalize
the periodic case. He was able to construct examples of multiply periodic
resolutions, but he was unable at that stage to make a definition based on that
idea, so he resorted to using the growth rate of $dim Ext_(k G)^i$. After the
introduction of varieties and further development of the theory, Benson and
Carlson were able to confirm his original intuition.

== Varieties and corestriction <sec:varieties-corestriction>

Experience shows that the corestriction#idx("corestriction") homomorphism from a
subgroup to a group carries relatively little information; often it is even
trivial. (See Lemma~@lem:cor-vanishes.) However, Carlson#idx("Carlson")
(@bib:Carlson1987) proved a remarkable theorem relating the sum total of _all
corestrictions_ from subgroups of index divisible by $p$ to the kernel of the
_restriction_ to the centre of a $p$-Sylow subgroup.

As usual, let $G$ be a finite group, and $k$ a field of characteristic $p$.
Then, for any abelian subgroup $A$ of $G$, $H(A) slash rad H(A)$ is a polynomial
ring, so
$
  frak(p)_A = rad (Ker res_(G -> A))
  = {xi in H(G) | res_(G -> A) xi "is nilpotent"}
$
is a prime ideal of $H(G)$. Where we need to indicate the dependence of this
ideal on the group $G$, we shall use the notation $frak(p)_(G,A) = frak(p)_A$.
Note also that for any subgroup $H$ of $G$,
Proposition~@prop:corestriction-product implies that $Im cor_(H -> G)$ is an
ideal in $H(G)$.

#theorem(title: [Carlson])[
  Let $G$ be a finite group, and let $Z$ be the centre of $P$, a $p$-Sylow
  subgroup of $G$. Let
  $
    J_G = sum_(p | (G:H)) Im cor_(H -> G) .
  $
  Then
  $
    iota_Z (X_Z) = V(J_G) = "the closed subspace of" X_G "defined by" J_G;
  $
  i.e. $frak(p)_Z = rad J_G$.
] <th:carlson-corestriction>

The proof is adapted from Evens and Feshbach#idx("Feshbach") (@bib:Evens1989)
which generalizes Carlson's theorem to compact Lie groups.

#proof[
  We first reduce to the case that $G$ is a $p$-group. By
  Proposition~@prop:hall-splitting, $res_(G -> P)$ is a monomorphism on to a
  direct summand of $H(P)$.

  #lemma[
    $res_(G -> P) (J_G) = res_(G -> P) (H(G)) ∩ J_P$.
  ] <lem:res-jg>

  #proof[
    Choose $H$ so that $p | (G : H)$. Then by the double coset formula
    (Theorem~@th:double-coset), $res_(G -> P) cor_(H -> G) alpha$ is a sum of
    terms of the form
    $
      cor_(g H g^(-1) ∩ P -> P) res_(g H g^(-1) -> g H g^(-1) ∩ P) g^* alpha
    $
    for appropriate double coset representatives $g in G$. To see that these
    terms lie in $J_P$, it suffices to show that $p | (P : g H g^(-1) ∩ P)$.
    However, since $p | (G : g H g^(-1))$ and $p divides.not (G : P)$, the
    diagram

    #subgroup-diamond
    shows that $p | (P : g H g^(-1) ∩ P)$. Thus, $res(J_G) subset.eq J_P$.

    Conversely, let $xi in J_P ∩ res(H(G))$. Then, $xi$ is stable
    (Corollary~@cor:stable-elements) and
    $
      res_(G -> P) cor_(P -> G) xi = (G : P) xi.
    $
    Since $xi$ is a sum of elements of the form $cor_(H -> P) eta$ where
    $p | (P : H)$, then so is $(G : P)^(-1) xi$. Hence, by the transitivity of
    transfer,
    $
      xi = res_(G -> P) cor_(P -> G) (G : P)^(-1) xi in res(J_G).
    $
  ]

  #lemma[
    $res_(G -> P) (frak(p)_(G,Z)) = res_(G -> P) (H(G)) ∩ frak(p)_(P,Z)$.
  ] <lem:res-p-z>

  #proof[
    This follows since $res$ is transitive and $res_(G -> P)$ is injective.
  ]

  We now assume that $G$ is a finite $p$-group.

  In the statement of the theorem, the centre $Z$ of $P$ may be replaced by its
  maximal elementary abelian $p$-subgroup $Z'$. For modulo radicals
  $res_(Z -> Z')$ is a monomorphism so, $frak(p)_Z = frak(p)_(Z')$ and
  $iota_Z (X_Z) = iota_(Z') (X_(Z'))$. Henceforth, we shall just write $Z$ for
  $Z'$.

  #lemma[
    $J_G subset.eq frak(p)_Z$, so $V(J_G) supset.eq iota_Z (X_Z)$.
  ] <lem:jg-subset>

  #proof[
    First, assume $H supset.eq.not Z$. Then, since $Z$ is central, no conjugate
    of $H$ contains $Z$. Thus, the double coset formula implies that the
    composition $res_(G -> Z) cor_(H -> G) = 0$ since, by
    Lemma~@lem:cor-vanishes, $cor_(K -> Z) = 0$ for all proper subgroups
    $K subset Z$.

    Suppose alternatively $H supset.eq Z$. In this case, the double coset
    formula yields $res_(G -> Z) cor_(H -> G) = (G : H) res_(H -> Z)$, which is
    zero if $p | (G : H)$. It follows that $J_G subset.eq frak(p)_Z$.
  ]

  The rest of the proof of the theorem is concerned with showing
  $
    V(J_G) subset.eq iota_Z (X_Z).
  $
  To this end, let $frak(p) in X_G$, and let $frak(q) in X_E$ be a source for
  $frak(p)$ ($E$ a vertex) as in Section~@sec:avrunin-scott. Assume moreover
  that $frak(p) in.not iota_Z (X_Z)$ so (by the definitions of _source_ and
  _vertex_) $E$ is not a subgroup of $Z$, i.e. $E$ is not central. Let
  $H = C_G (E)$, which by the previous remark is a proper subgroup of $G$. We
  shall show $frak(p) in.not V(Im cor_(H -> G)) supset.eq V(J_G)$.

  As in Section~@sec:quillen-stratification, modulo its radical, $H(E)$ is a
  symmetric algebra on the $k$-subspace spanned by $hat(E)$. Consider, as
  before, the product $epsilon_E in H(E)$ of the _non-zero_ elements of
  $hat(E)$. For each $xi in H(E)$, let $tilde(xi) = N_(E -> H) (xi)$. Then
  $
    res_(H -> E) tilde(xi) = xi^((H:E))
  $ <eq:norm-restriction>
  but
  $
    res_(H -> E') tilde(epsilon)_E = 0
  $ <eq:norm-vanishing>
  for any elementary abelian $p$-subgroup $E'$ of $H$ which does not contain
  $E$. These facts follow from Theorem~@th:norm-properties; the first follows
  from (N4), and the second follows from the double coset formula (N3) since any
  conjugate of $E'$ intersects $E$ in a proper subgroup and $res epsilon_E = 0$
  for such a subgroup.

  Let $W = N_G (E) slash C_G (E)$. Then, by Corollary~@cor:trace-surjective,
  $epsilon_E^q = Tr_W (mu)$ for some $mu in H(E)$ and some power $q$. Since
  $epsilon_E$ is invariant under $W$, we have
  $
    Tr_W (res_(H -> E) (tilde(epsilon)_E tilde(mu)))
    & = Tr_W (epsilon_E^((H:E)) mu^((H:E))) \
    & = epsilon_E^((H:E)) Tr_W (mu)^((H:E)) = epsilon_E^r
  $ <eq:trace-identity>
  where $r = (q + 1)(H : E)$.

  Let $tilde(alpha) = tilde(epsilon)_E tilde(mu) in H(H)$. We shall show that
  $cor_(H -> G) tilde(alpha) in.not frak(p)$, so that
  $frak(p) in.not V(Im cor_(H -> G))$. For this, it suffices in turn to show
  that
  $
    res_(G -> E) cor_(H -> G) tilde(alpha) in.not frak(q).
  $
  However, by Theorem~@th:double-coset, we have the double coset decomposition
  $
    res_(G -> E) cor_(H -> G) tilde(alpha)
    = sum cor_(g H g^(-1) ∩ E -> E)
    g^* (res_(H -> H ∩ g^(-1) E g) tilde(alpha)).
  $
  Since $tilde(epsilon)_E$ is a factor of $tilde(alpha)$, @eq:norm-vanishing
  yields $res_(H -> H ∩ g^(-1) E g) tilde(alpha) = 0$ if
  $H ∩ g^(-1) E g supset.eq.not E$, i.e. if $g^(-1) E g != E$. Hence, the only
  double cosets in the sum are those coming from left (right) cosets of
  $H = C_G (E)$ in $N_G (E)$. Thus, the sum is just
  $Tr_W (res_(H -> E) tilde(alpha))$, and applying @eq:trace-identity gives
  $
    res_(G -> E) cor_(H -> G) tilde(alpha)
    = Tr_W (res_(H -> E) tilde(epsilon)_E tilde(mu)) = epsilon_E^r.
  $
  However, since $frak(q)$ is a source for $frak(p)$ with vertex $E$, it follows
  that $frak(q) in X_E^+$ whence no power of $epsilon_E$ vanishes at $frak(q)$.
  Hence, $res_(G -> E) (cor_(H -> G) tilde(alpha)) in.not frak(q)$ as claimed.

  This completes the proof of the theorem.
]

#exercise[
  Let $G$ be finite, and let $Z$ be the centre of a $p$-Sylow subgroup $P$ of
  $G$. Let $J'_G$ be the sum of the ideals $Im cor_(H -> G)$ where $H = C_P (x)$
  for $x in P$, $x in.not Z$, $x$ of order $p$. Prove
  $
    iota_Z (X_Z) = V(J_G) = V(J'_G).
  $
  Hint: In the above argument, with $G = P$,
  $H = C_G (E) subset.eq C_G (x) != G$ for some non-central element $x in E$.
] <exc:jg-prime>

== Depth <sec:depth>

As usual, let $G$ be a finite group and $k$ a field of characteristic $p > 0$.
If $M$ and $N$ are finitely generated $k G$-modules, we shall consider the
$H(G)$-module $Ext_(k G)^* (M, N)$. The variety $X_G (M)$ tells us something
about the structure of this module, but there are other invariants of modules
which play an important role in commutative algebra. We shall consider here one
such invariant, namely the _depth_.#idx("depth")

Recall a few definitions. Let $R$ be a graded (strictly) commutative ring with
$R^0 = k$ and $R^i = 0$ for $i < 0$. Note that $R$ is necessarily a $k$-algebra
and that the ideal $frak(m)$ of elements of positive degree is maximal. For
convenience, call such a ring a _$G$-algebra over $k$_. Assume in addition that
$R$ is noetherian, and let $A$ be a finitely generated graded $R$-module. An
$R$-sequence on $A$ (relative to $frak(m)$) is a sequence of homogeneous
elements $mu_1, mu_2, dots, mu_n in frak(m)$ such that for each
$i = 1, 2, dots, n$, $mu_i$ does not annihilate any non-trivial element of
$A slash (mu_1 A + dots.c + mu_(i-1) A)$.

The $R$-depth of $A$ (relative to $frak(m)$) is defined as the _common_ length
of all maximal $R$-sequences (from $frak(m)$) on $A$. See Kaplansky
(@bib:Kaplansky1974, Section~3-1)---which uses the synonym 'grade' for
'depth'---for a discussion of the basic theory. Some theorems about depth are
stated for local rings using the unique maximal ideal or for other rings using
the Jacobson radical, but these theorems also hold for noetherian $G$-rings
relative to the unique graded maximal ideal. Concentration on homogeneous
elements introduces no essential difficulties. Finally, the quotient modules
$A slash (mu_1 A + dots.c + mu_(i-1) A)$ are never trivial for graded modules
over $G$-rings. See Stanley#idx("Stanley") (@bib:Stanley1978), which is the
source for much of our terminology, for discussion of the graded case.

The following inequality is an immediate consequence of the definition.
$
  R"-depth of" (A_1 ⊕ A_2) <= min(R"-depth of" A_1, R"-depth of" A_2).
$ <eq:depth-inequality>

In fact, equality holds in @eq:depth-inequality. This follows, for example, from
the following characterization of depth (relative to $frak(m)$). The $R$-depth
of $A$ is the least non-negative integer $n$ such that $Ext_R^n (k, A) != 0$.
(See Kaplansky (@bib:Kaplansky1974, Appendix~3-1).)

Duflot#idx("Duflot") (@bib:Duflot1981) derived an inequality for depth for the
_equivariant cohomology_ of a finite group acting on a space for the trivial
module $k$. Here we give another proof of Duflot's theorem for group cohomology
(where the space is a point) but for general modules.

#theorem(title: [Duflot])[
  Let $k$ be a field of characteristic $p > 0$. Let $G$ be a finite group and
  $M$ and $N$ finitely generated $k G$-modules. Let $E$ be an elementary abelian
  $p$-subgroup of $G$ contained in the centre of a $p$-Sylow subgroup which acts
  trivially on $Hom_k (M, N)$. If $Ext_(k G)^* (M, N) != 0$, then
  $
    H(G)"-depth of" Ext_(k G)^* (M, N) >= "rank of" E.
  $
] <th:duflot>

#proof(closed: false)[
  We first reduce to the case $G$ is a $p$-group.

  Let $P$ be a $p$-Sylow subgroup of $G$. By Proposition~@prop:hall-splitting we
  have a direct sum decomposition
  $
    H^* (P, Hom_k (M, N)) ≅ Ext_(k P)^* (M, N) ≅ Ext_(k G)^* (M, N) ⊕ T
  $ <eq:depth-split>
  where everything is an $H(G)$-module. By @eq:depth-inequality, it follows that
  $
    H(G)"-depth of" Ext_(k G)^* (M, N) >= H(G)"-depth of" Ext_(k P)^* (M, N).
  $
  To complete the reduction to $P$, it suffices to show that
  $
    H(G)"-depth of" Ext_(k P)^* (M, N) = H(P)"-depth of" Ext_(k P)^* (M, N).
  $
  This follows from the following lemma.

  #lemma[
    Let $R$ and $S$ be noetherian $G$-algebras over $k$ with $S$ an integral
    extension of $R$. Let $frak(m)$ be the maximal ideal of elements of positive
    degree in $R$ and $frak(M)$ the corresponding maximal ideal in $S$. Finally,
    let $A$ be a finitely generated graded $S$-module. Then
    $
      R"-depth of" A "relative to" frak(m)
      = S"-depth of" A "relative to" frak(M).
    $
  ] <lem:depth-integral>

  #proof[
    It is clear that any $R$-sequence (from $frak(m)$) on $A$ is an $S$-sequence
    (from $frak(M)$) on $A$. Let $mu_1, mu_2, dots, mu_n in frak(m)$ be a
    maximal $R$-sequence on $A$. It suffices to show that it is also a maximal
    $S$-sequence. By maximality, any $mu in frak(m)$ annihilates some
    non-trivial element of $overline(A) = A slash (mu_1 A + dots.c + mu_n A)$.
    By Kaplansky (@bib:Kaplansky1974, Theorem~82) there is a non-trivial element
    $overline(alpha) in overline(A)$ such that $frak(m) overline(alpha) = 0$.
    Let $xi in frak(M)$ be homogeneous. Then $xi$ satisfies an integral relation
    $
      xi^k + nu_1 xi^(k-1) + dots.c + nu_k = 0
    $
    with $nu_i in R$, and by picking out homogeneous components we may assume
    each $nu_i in frak(M) ∩ R = frak(m)$. It follows that
    $xi^k overline(alpha) = 0$ for at least one $k > 0$. If we choose $k$
    minimal, it follows that $xi$ annihilates the non-trivial element
    $xi^(k-1) overline(alpha) in overline(A)$. Thus, the given sequence cannot
    be extended by any element of $frak(M)$, and is a maximal $S$-sequence as
    required.
  ]

  Suppose now that $G$ is a $p$-group and $E$ is an elementary abelian subgroup
  of rank $d$ contained in its centre, which acts trivially on $Hom_k (M, N)$.
  Let ${x_1, dots, x_d}$ be an $FF_p$-basis for $E$, and let
  ${xi_1, dots, xi_d}$ be a dual basis for $E^*$ which we may view as embedded
  in $H(E)$ as a subspace of degree 2. Finally, let $zeta_i = N_(E -> G) (xi_i)$
  for $i = 1, dots, d$. We shall prove that $zeta_1, zeta_2, dots, zeta_d$ is an
  $H(G)$-sequence on $A = Ext_(k G)^* (M, N)$ provided the latter is
  non-trivial.

  Let $overline(A)_j = A slash (zeta_1 A + dots.c + zeta_(j-1) A)$ (with the
  convention $overline(A)_1 = A$). Note that $zeta_j$ does not annihilate a
  non-trivial element of $overline(A)_j$ if and only if no positive power of
  $zeta_j$ does so. Fix an $i$ and let $C$ be the cyclic central subgroup of $G$
  generated by $x = x_i$. By Theorem~@th:norm-properties
  $
    res_(G -> C) (N_(E -> G) (xi_i)) = xi^q
  $
  where $xi = res_(E -> C) (xi_i)$ spans $H^2 (C, k)$ and $q = (G : E)$. The
  group extension
  $
    1 -> C -> G -> G slash C -> 1
  $
  induces two spectral sequences
  $
    H^* (G slash C, H^* (C, k)) = H^* (G slash C, k) ⊗ H^* (C, k)
    => H^* (G, k)
  $ <eq:depth-ss-coeff>
  and
  $
    H^* (G slash C, Ext_(k C)^* (M, N)) => Ext_(k G)^* (M, N)
  $ <eq:depth-ss-mod>
  with the latter a module over the former. (See the proof of
  Lemma~@lem:quillen-venkov.) $xi^q$ (or any power of it) is a universal cycle
  in $E_2^(0,*)$ for the spectral sequence @eq:depth-ss-coeff. As in the proof
  of Lemma~@lem:spectral-stops, it is not hard to see that both spectral
  sequences stop, i.e. there is an $r$ such that $E_r = E_infinity$. Let
  $B = sum_(n=0)^infinity F^(n-r+1) Ext_(k G)^n (M, N)$. The elements of $B$
  represent all elements of $tilde(B) = sum_(t<r) E_infinity^(*,t)$ in
  @eq:depth-ss-mod, i.e. all terms _below_ the line $t = r$. Since we can use
  multiples of $r$ just as well as $r$, there is no loss of generality in
  assuming that $r$ is a multiple of $2q$ so that
  $
    xi^(r slash 2) = res_(G -> C) zeta_i^(r slash 2 q).
  $
  The argument below is not sensitive to replacing $zeta_i = zeta$ by some
  power, so we shall suppose $r = 2q$.

  Multiplication by $xi^(r slash 2)$ is an isomorphism of the $t$th row of the
  $E_2$-term of the spectral sequence @eq:depth-ss-mod on to its $(t + r)$th
  row. This is clear for $t > 0$ by the known multiplicative structure for the
  cohomology of $C$, and, under the hypothesis of trivial $C$-action, it is also
  true for $t = 0$ since
  $
    Ext_(k C)^0 (M, N) ≅ Hom(M, N)^C ≅ Hom_k (M, N).
  $
  Since $xi^(r slash 2)$ is a universal cycle in the spectral sequence
  @eq:depth-ss-coeff, it follows that multiplication by that element is an
  isomorphism of one row on to another for each term $E_(r')$ including
  $r' = infinity$. It follows that $E_infinity = k[xi^(r slash 2)] ⊗ tilde(B)$
  and since $zeta in H(G)$ represents $xi^(r slash 2)$, it follows that
  $Ext_(k G)^* (M, N) = k[zeta] ⊗ B$.

  Consider now the elements $zeta_j$ for $j != i$. Since $C subset.eq E$ and
  since $xi_j$ is the inflation of some element $eta'_j in H^2 (E slash C, k)$,
  it follows from Theorem~@th:norm-properties that
  $
    zeta_j = N_(E -> G) (xi_j) = N_(E -> G) (inf eta'_j)
    = inf N_(E slash C -> G slash C) (eta'_j).
  $
  Being inflations, $zeta_j$, $j != i$, represent elements in the bottom row
  ($t = 0$) of the $E_infinity$ term of the spectral sequence
  @eq:depth-ss-coeff. The fact that $zeta_1, dots, zeta_d$ is an $H(G)$-sequence
  on $Ext_(k G)^* (M, N)$ now follows from the following argument.

  Let $R = Im inf_(G slash C -> G) ∩ H(G)$, and let
  $frak(q) = (mu_1, dots, mu_j)$ be a homogeneous ideal in $R$ consisting of
  elements of positive degree. (For example, let $frak(q)$ be generated by a
  subset of ${zeta_j | j != i}$.) As above,
  $
    A = Ext_(k G)^* (M, N) ≅ R[zeta] ⊗_R B = B[zeta].
  $

  #lemma[
    With the above notation, $zeta$ does not annihilate any non-trivial element
    of $A slash frak(q) A$.
  ] <lem:zeta-regular>

  #proof[
    Let $alpha in A$, and suppose $zeta alpha = sum_i mu_i alpha_i$ where
    $alpha_i in A$. Each $alpha_i$ may be written uniquely:
    $
      alpha_i = alpha'_i zeta + gamma_i
    $
    where $alpha'_i in A$ and $gamma_i in B$. It follows that
    $
      zeta (alpha - sum_i mu_i alpha'_i) = sum_i mu_i gamma_i in B,
    $
    which implies that both sides are 0. Since $zeta$ does not annihilate any
    element of $A = B[zeta]$, it follows that
    $
      alpha = sum_i mu_i alpha'_i equiv 0 mod frak(q) A
    $
    as claimed.

    This completes the proof of the theorem.
  ]
]

The following useful fact about $R$-sequences is referred to in Stanley
(@bib:Stanley1978, p.~63).

#proposition[
  Let $R$ be a $G$-algebra over $k$, and let $A$ be a finitely generated graded
  $R$-module. Any $R$-sequence $theta_1, theta_2, dots, theta_n$ on $A$ forms an
  algebraically independent set, and $A$ is a free module over
  $k[theta_1, theta_2, dots, theta_n]$.
] <prop:regular-sequence-free>

In general, $A$ is not of finite rank over $k[theta_1, dots, theta_n]$. In the
case when it is, $A$ is called a _Cohen–Macaulay module_.#idx(
  "Cohen–Macaulay module",
)

#proof[
  We argue as in Cartan and Eilenberg (@bib:Cartan1956, Proposition~5.2), but by
  induction on $n$.

  Let $n = 1$. Choose homogeneous elements $alpha_i$, $i in cal(I)$, whose
  images in $A slash theta_1 A$ form a $k$-basis. Then ${alpha_i | i in cal(I)}$
  is a $k[theta_1]$-basis for $A$. For to check that it spans, let
  $alpha = sum_i c_i alpha_i + theta_1 alpha'$ and note that $alpha'$ has lower
  degree than $alpha$. (By finite generation, there is a lowest possible
  degree.) Similarly, to check that it is linearly independent, use the fact
  that $theta_1$ is not a zero divisor in $A$, and argue inductively on the
  minimal degree of a coefficient in a linear relation.

  Suppose $n > 1$. By induction, $A$ is free over
  $k[theta_1, dots, theta_(n-1)]$, and
  $overline(A) = A slash (theta_1 A + dots.c + theta_(n-1) A)$ is free over
  $k[theta_n]$. Choose ${alpha_i | i in cal(I)}$ such that its image in
  $overline(A)$ is a $k[theta_n]$-basis. Let
  $cal(S) = {theta_n^j alpha_i | j in NN, i in cal(I)}$, and let $F$ be the free
  $k[theta_1, dots, theta_(n-1)]$-module on this set. The canonical morphism
  $f : F -> A$ yields an exact sequence
  $
    0 -> K = Ker f -> F -> A -> C = Coker f -> 0.
  $
  Let $I = (theta_1, dots, theta_(n-1))$. Tensoring over
  $k[theta_1, dots, theta_(n-1)]$ with $k$ yields
  $
    F slash I F -> A slash I A -> C slash I C -> 0,
  $
  but by construction $F slash I F -> A slash I A$ is an isomorphism. Hence,
  $C slash I C = 0$, which, as noted above, implies $C = 0$. Thus, $F -> A$ is
  an epimorphism, and we obtain
  $
    Tor_1^(k[theta_1, dots, theta_(n-1)]) (A, k)
    -> K slash I K -> F slash I F -> A slash I A -> 0.
  $
  Since $A$ is free over $k[theta_1, dots, theta_(n-1)]$ by the induction
  hypothesis, the $Tor$ term vanishes. However, since
  $F slash I F -> A slash I A$ is an isomorphism, this means that
  $K slash I K = 0$, i.e. $K = 0$, and $F -> A$ is an isomorphism.
]

#corollary[
  Let $G$ be a finite group and $E$ an elementary abelian subgroup contained in
  the centre of a $p$-Sylow subgroup of $G$. Let $k$ be a field of
  characteristic $p > 0$, and let $M$ and $N$ be finitely generated
  $k G$-modules such that $E$ acts trivially on $Hom_k (M, N)$. Then we can find
  elements $zeta_1, zeta_2, dots, zeta_d in H^* (G, k)$ of even degree such that
  $H^* (E, k)$ is a finite module over the polynomial subring
  $k[res zeta_1, dots, res zeta_d]$ and $Ext_(k G)^* (M, N)$ is a free module
  over the polynomial ring $k[zeta_1, dots, zeta_d]$.
] <cor:duflot-free>

#exercise[
  Suppose the $p$-Sylow subgroups of $G$ are abelian. Show that $H^* (G, k)$ is
  a Cohen–Macaulay module over $H(G)$.
] <exc:cohen-macaulay>
