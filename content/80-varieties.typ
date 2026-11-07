#import "main-defs.typ": (
  Ext, FF, Hom, Id, Im, Ker, QQ, ZZ, idx, inf, rad, rank, res, sidx, spec,
)
#import "diagrams/80-varieties.typ": twist-triangle
#import "statements.typ": (
  corollary, exercise, lemma, multline, proof, proposition, theorem,
)

= Varieties and complexity <ch:varieties>

== The variety of a module <sec:variety-module>

We shall use some basic facts about the prime ideal spectrum of a commutative
ring. Good sources for this material are Bourbaki (@bib:Bourbaki1972) and Atiyah
and Macdonald (@bib:Atiyah1969). The latter text summarizes most of the relevant
facts in exercises.

In what follows, unless otherwise asserted, $k$ is a field of characteristic $p$
and $G$ is a finite group. Define#idx(
  "$H(G)$",
  display: [$H(G)$],
  sort: "hg",
)#sidx($H(G)$, "H(G)", sort: "009")
$
  H(G) = H(G, k) = cases(
    H^(e v) (G, k) & quad "for" p "odd",
    H^* (G, k) & quad "for" p = 2,
  )
$
and let $X_G$#idx(
  "X_G: variety of a group",
  display: [$X_G$: variety of a group],
  sort: "xg",
)#sidx($X_G$, "X_G", desc: [variety of a group], sort: "026") denote the
topological space underlying the _prime ideal spectrum_#idx(
  "prime ideal spectrum",
)#idx("spectrum") $spec(H(G, k))$. (Recall that the set of prime ideals of any
commutative ring $R$ becomes a topological space under the Zariski topology#idx(
  "Zariski topology",
). Technically, the notation $spec(R)$ should be reserved for the _affine
scheme_ associated with $R$, so we shall distinguish the topological
space---which is all that will concern us here---by the notation
$|spec(R)| = |spec(R slash rad R)|$.) $X_G$ will be called the _variety_#idx(
  "variety",
) of the group $G$.

In this section and in what follows, the term $rad$ for a ring or ideal will
refer to the so-called _nil radical_.#idx("nil radical")#idx("radical, nil")
However, for a finitely generated commutative algebra over a field, the nil
radical is the same as the Jacobson radical#idx("Jacobson radical"). (See Atiyah
and Macdonald (@bib:Atiyah1969, Chapter~5, Exercise~24).)

Suppose that $M$ and $N$ are finitely generated $k G$-modules. If $U -> k$ is a
$k G$-projective resolution, then it follows that $U ⊗ M -> k ⊗ M = M$ is a
$k G$-projective resolution of $M$. For it is certainly acyclic, so all we have
to check is that $U ⊗ M$ is projective if $U$ is. This follows easily from the
case $U = k G$ in which we can exhibit an explicit isomorphism from $k G ⊗ M$ to
the $k G$-free module $k G ⊗ tilde(M)$ where $tilde(M)$ is the vector space $M$
with trivial $G$-action. Namely, let $x ⊗ m |-> x ⊗ x^(-1) m$. This defines an
isomorphism (with inverse defined by $x ⊗ m |-> x ⊗ x m$), and it is easy to
check that it is a $G$-homomorphism $k G ⊗ M -> k G ⊗ tilde(M)$. (Compare with
the proof of Lemma~@lem:hom-h-cohomology.)

Since $Hom_G (U ⊗ N, M) ≅ Hom_G (U, Hom_k (N, M))$ it follows that there is a
natural equivalence of functors
$
  Ext^*_(k G) (N, M) ≅ H^* (G, Hom(N, M)).#idx(
    "H^* (G, \"Hom\"(N, M))",
    display: [$H^* (G, Hom(N, M))$],
    sort: "hghomnm",
  )#sidx($H^* (G, Hom(N, M))$, "H^*(G,Hom(N,M))", sort: "010")
$
(If $k = ZZ$, then a simple spectral sequence argument
(Exercise~@exc:ext-spectral) shows that there is a long exact sequence
#multline(
  $dots.c -> H^n (G, Hom_ZZ (N, M)) -> Ext^n_(ZZ G) (N, M)$,
  $-> H^(n-1) (G, Ext^1_ZZ (N, M)) -> H^(n+1) (G, Hom_ZZ (N, M)) -> dots$,
)
so the situation is a bit more complicated.)

Since, under the above circumstances, $Hom(N, M)$ is a finite dimensional
$k$-space, it follows that we may view $Ext^*_(k G) (N, M)$#idx(
  "\"Ext\"_(k G) for k a field",
  display: [$Ext_(k G)$ for $k$ a field],
  sort: "ext kg for k a field",
)#sidx(
  $Ext_(k G)$,
  "Ext_kG",
  desc: [for $k$ a field],
  colon: false,
  sort: "032",
) as a finitely generated module over the noetherian ring $H(G, k)$. We shall
usually obtain this module structure through the above isomorphism, but it could
also be defined directly as a composition
$
  Ext^*_G (k, k) ⊗ Ext^*_G (N, M) & -> Ext^*_(G times G) (k ⊗ N, k ⊗ M) \
                                  & -> Ext^*_G (k ⊗ N, k ⊗ M)
$
in essentially the same way as we defined the cup product for $H^* (G)$ in the
first place. Consider, in particular, the case $M = N$. Then $Hom(M, M)$ is a
finite dimensional $k$-algebra, and $k -> Hom(M, M)$ defined by $1 |-> Id$
induces a ring homomorphism
$
  H^* (G, k) -> H^* (G, Hom(M, M)) = Ext^*_(k G) (M, M)
$
and $H(G, k)$ is carried into the centre of $Ext^*_(k G) (M, M)$. To see this,
consider the consequences of the diagram
#twist-triangle
where $A = Hom(M, M)$.

Let#idx(
  "frak(a)_G (M)",
  display: [$frak(a)_G (M)$],
  sort: "germagm",
)#sidx($frak(a)_G (M)$, "a_G(M)", sort: "033")
$
  frak(a)_G (M) & = Ker{H(G, k) -> H^* (G, Hom(M, M))} \
                & = "ann"_(H(G)) (Ext^*_(k G) (M, M))
$
and let $I_G (M)$#idx(
  "I_G (M)",
  display: [$I_G (M)$],
  sort: "igm",
)#sidx($I_G (M)$, "I_G(M)", sort: "016") be the radical of $frak(a)_G (M)$. Set
$
  X_G (M) = V(frak(a)_G (M)) = |spec(H(G) slash frak(a)_G (M))|
  = |spec(H(G) slash I_G (M))|.
$
(If $frak(a)$ is an ideal, $V(frak(a))$#idx(
  "V(frak(a)): closed subspace defined by an ideal",
  display: [$V(frak(a))$: closed subspace defined by an ideal],
  sort: "vgerma",
)#sidx(
  $V(frak(a))$,
  "V(a)",
  desc: [closed subspace defined by an ideal],
  sort: "024",
) is the closed subspace of $X_G$ defined by $frak(a)$, i.e. the set of prime
ideals $frak(p) supset.eq frak(a)$.) $X_G (M)$#idx(
  "X_G (M): variety of a module",
  display: [$X_G (M)$: variety of a module],
  sort: "xgm",
)#sidx($X_G (M)$, "X_G(M)", desc: [variety of a module], sort: "027") is called
the _variety of the module_#idx("variety of a module") $M$. It may also be
identified as the set of points $frak(p) in X_G$ such that the localization
$H^* (G, Hom(M, M))_frak(p) != 0$, i.e. it is the _support_ of the $H(G)$-module
$H^* (G, Hom(M, M)) = Ext^*_G (M, M)$.

Clearly, $X_G (k) = X_G$.

More generally, we could define analogous objects for $Ext^*_(k G) (N, M)$ for
any pair of $k G$-modules $M, N$. We shall show that for fixed $M$ we obtain
_the same result_ for any $N$. To this end, consider the $k G$-pairing
$
  Hom(M, M) ⊗ Hom(N, M) -> Hom(N, M)
$
given by $g ⊗ f |-> g ∘ f$. Through the cup product, this induces an
$H(G, k)$-pairing
$
  H^* (G, Hom(M, M)) ⊗ H^* (G, Hom(N, M)) -> H^* (G, Hom(N, M))
$
which we denote $alpha ∘ beta$. Then any $alpha in Ext^*_(k G) (N, M)$ can be
written $alpha = Id ∘ alpha$ where $Id in Ext^0_(k G) (M, M) = Hom_G (M, M)$.
Thus, for $xi in frak(a)_G (M)$, we have
$
  xi Ext^*_G (N, M) & = xi (Id ∘ Ext^*_(k G) (N, M)) \
                    & = (xi Id) ∘ H^* (G, Hom(N, M)) = 0
$
for any $N$. Conversely, if $xi$ annihilates $Ext^*_(k G) (N, M)$ for every $N$,
then it certainly annihilates $Ext^*_(k G) (M, M)$.

Clearly, the same argument applies with the roles of $M$ and $N$ reversed. Thus
we have proved the following result.

#proposition[
  Let $M$ be a finitely generated $k G$-module, and let $xi in H(G)$. Then the
  following are equivalent.
  #enum(numbering: "(i)")[
    $xi in frak(a)_G (M)$.
  ][
    $xi Ext^*_(k G) (N, M) = 0$ for every $N$.
  ][
    $xi Ext^*_(k G) (M, N) = 0$ for every $N$.
  ][
    $xi Id = 0$ for $Id in Hom_G (M, M) subset.eq Ext^*_(k G) (M, M)$.
  ]
] <prop:annihilator>

The corresponding result for the radical of $frak(a)_G (M)$ is sometimes useful.

#corollary[
  Let $M$ be a finitely generated $k G$-module. Then $I_G (M)$ is the set of all
  $xi in H(G)$ such that there is a $j > 0$ with $xi^j Ext^*_G (N, M) = 0$
  (alternatively $xi^j Ext^*_G (M, N) = 0$) for every finitely generated
  $k G$-module $N$.
] <cor:radical-annihilator>
_Notes._
#enum(numbering: "1.")[
  The proposition says that $X_G (M)$ is the union of the supports of the
  $H(G)$-modules $Ext^*_G (M, N)$ --- in essence its original definition. (See
  Alperin and Evens (@bib:Alperin1981).) The observation that one could use the
  module $Hom(M, M)$ is due to Carlson#idx("Carlson") (@bib:Carlson1983).
][
  The product structure on $Ext_(k G) (-, -)$ induced by the pairing
  $
    Hom(M, N) ⊗ Hom(L, M) -> Hom(L, N)
  $
  for $k$ a field is the same as the _Yoneda product_#idx("Yoneda product")
  $alpha ∘ beta$. (See Mac Lane (@bib:MacLane1963, Section~III.5) or (Hilton and
  Stammbach @bib:Hilton1971, Section~IV.9) for a general discussion of Yoneda
  theory.) For more general $k$ there are cup product pairings
  $
    H^* (G, k) ⊗ Ext^*_(k G) (M, N) -> Ext^*_(k G) (M, N) \
    Ext^*_(k G) (M, N) ⊗ H^* (G, k) -> Ext^*_(k G) (M, N).
  $
  It is possible to show that, for $alpha in Ext^p_(k G) (M, N)$,
  $beta in Ext^q_(k G) (L, M)$, and $chi in H^r (G, k)$,
  $
     chi(alpha ∘ beta) & = (chi alpha) ∘ beta \
    (alpha ∘ beta) chi & = alpha ∘ (beta chi).
  $
][
  In the current notation, the original definition of the variety of $M$ gives
  $X_G (M^*)$ where $M^* = Hom(M, k)$. Fortunately, we have the following
  proposition.
]

#proposition[
  For every finitely generated $k G$-module $M$, we have
  $
    X_G (M) = X_G (M^*).
  $
] <prop:dual-variety>

#proof[
  Sending $f : M -> M$ into its dual $f^* : M^* -> M^*$ provides a linear
  isomorphism
  $
    Hom(M, M) ≅ Hom(M^*, M^*)
  $
  (in fact an anti-isomorphism of algebras) which can be seen to be a $k G$-map.
  Hence, the two cohomology modules have the same support.
]

#proposition[
  Suppose $0 -> M' -> M -> M'' -> 0$ is a short exact sequence of finitely
  generated $k G$-modules. Then
  $
    X_G (M) subset.eq X_G (M') union X_G (M''),
  $
  and a similar relation applies for any permutation of ${M', M, M''}$. If the
  sequence splits, then
  $
    X_G (M) = X_G (M') union X_G (M'').
  $
] <prop:variety-exact>

#proof[
  For each finitely generated $k G$-module $N$,
  $
    Ext^*_(k G) (N, M') -> Ext^*_(k G) (N, M) -> Ext^*_(k G) (N, M'')
  $
  is exact. Choose $j'$ such that $xi^(j') Ext^*_(k G) (N, M') = 0$ for every
  finitely generated $k G$-module $N$. Similarly, choose $j''$ such that
  $xi^(j'') Ext^*_(k G) (N, M'') = 0$ for every such $N$. Then
  $xi^(j'') Ext^*_(k G) (N, M)$ is in the image of $Ext^*_(k G) (N, M')$, and
  $
    xi^(j' + j'') Ext^*_(k G) (N, M) = 0
  $
  for every such $N$. Hence,
  $
    I_G (M) supset.eq I_G (M') ∩ I_G (M'')
  $
  and the result follows from the fact that $V(-)$ inverts inclusions and
  carries intersections to unions.

  According to Proposition~@prop:connecting-cup the connecting homomorphism
  $
    Ext_(k G) (N, M'') -> Ext_(k G) (N, M')
  $
  is a morphism of $H(G)$-modules, so we may mimic the above argument for any
  permutation of the modules $M', M, M''$.

  The case of the direct sum $M = M' ⊕ M''$ is left as an exercise for the
  reader.
]

The argument in the proof of Proposition~@prop:variety-exact actually shows the
following.

#corollary[
  $xi in I_G (M)$ if and only if for each simple module $N$,
  $
    xi^j Ext^*_(k G) (N, M) = 0
  $
  for some $j > 0$. A similar result holds using instead
  $
    xi^j Ext^*_(k G) (M, N) = 0.
  $
] <cor:simple-modules>

#proposition[
  If $G$ is a $p$-group and $M$ is a finitely generated $k G$-module, then
  $X_G (M)$ is the support of the $H(G)$-module $H^* (G, M)$.
] <prop:p-group-variety>

#proof[
  If $G$ is a $p$-group, the only simple $k G$-module is $k$ so we are reduced
  to considering $Ext^*_G (k, M) = H^* (G, M)$.
]

== Subgroups <sec:varieties-subgroups>

If $H$ is a subgroup of $G$, then we denote by#idx(
  "iota_(H -> G)",
  display: [$iota_(H -> G)$],
  sort: "iotahg",
)#sidx($iota_(H -> G)$, "iota_(H->G)", sort: "046") $iota_(H -> G) : X_H -> X_G$
the map induced by the ring homomorphism $res_(G -> H) : H(G) -> H(H)$. If the
context makes the meaning clear, we shall omit part or all of the subscript in
$iota_(H -> G)$. By Corollary~@cor:noetherian-module, $H(H)$ is a finite module
over $Im res ≅ H(G) slash Ker res$, so by the Going-up Theorems for noetherian
rings, the induced map
$
  X_H -> |spec Im res|
$
is surjective with _each point having a finite pre-image_. (Each prime ideal of
$Im res$ is the intersection with a prime ideal in the over-ring $H(H)$ and the
number of such prime ideals above it is finite. See Atiyah and Macdonald
(@bib:Atiyah1969, Chapter~8, Exercise~4).) It follows that
$
  iota_H (X_H) = V(Ker res) = |spec(H(G) slash Ker res)| = |spec Im res|
$
and by a similar argument for any $H$-module $M$,
$
  iota_H (X_H (M)) = V(res^(-1) (I_H (M)))
  = |spec(H(G) slash res^(-1) (I_H (M)))|.
$
Note that there are some _notational difficulties_#idx(
  "restriction of a module to a subgroup, notation for",
) in the above discussion. If $M$ is a $G$-module, it is usual in the literature
on representation theory to denote the $H$-module obtained by restriction by
$M_H$#idx(
  "M_G: coinvariants of G on M",
  display: [$M_G$: coinvariants of $G$ on $M$],
) or $M "↓"_H^G$. Unfortunately, the first notation has been preempted in group
homology, and the second notation is a bit cumbersome. Hence, as previously in
this book, we shall just use the symbol $M$ and hope that the context will make
clear what it is supposed to be a module over.

#proposition[
  Let $M$ be a finitely generated $k G$-module. Then
  $
    I_G (M) subset.eq res^(-1) (I_H (M))
  $
  i.e.
  $
    X_G (M) supset.eq iota_H (X_H (M)).
  $
] <prop:variety-subgroup>

#proof[
  It suffices to show that if $xi in I_G (M)$, then some power of
  $res xi in H(H)$ annihilates $Ext^*_H (M, T)$ for every $k H$-module $T$. By
  the Eckmann–Shapiro Lemma, we have an $H(G)$-module isomorphism
  $
    H^* (G, Hom(M, T) "↑"_H^G) ≅ H^* (H, Hom(M, T)).
  $
  However, for $M$ a $k G$-module, we have
  $
    Hom(M, T) "↑"_H^G & = Hom_H (k G, Hom(M, T)) \
                      & quad ≅ Hom(M, Hom_H (k G, T)) ≅ Hom(M, T "↑"_H^G)
  $
  and some power of $xi$ annihilates $H^* (G, Hom(M, T "↑"_H^G))$.

  (Note that we could equivalently have directly invoked
  $
    Ext^*_G (M, Hom_H (k G, T)) ≅ Ext^*_H (M, T)
  $
  which is a form of the Eckmann–Shapiro Lemma for $Ext$ mentioned in
  Section~@sec:restriction.)
]

#proposition[
  If $P$ is a $p$-Sylow subgroup of $G$ and $M$ is a finitely generated
  $k G$-module, then
  $
    I_G (M) = res^(-1) (I_P (M)), italic(" i.e. ") iota_P (X_P (M)) = X_G (M).
  $
] <prop:sylow-variety>

#proof[
  We need only prove that $I_G (M) supset.eq res^(-1) (I_P (M))$. Let
  $res xi in I_P (M)$, i.e. assume some power of $res xi$ annihilates
  $H^* (P, Hom(M, M))$. Since
  $
    H^* (G, Hom(M, M)) -> H^* (P, Hom(M, M))
  $
  is a monomorphism, it follows that some power of $xi$ annihilates
  $
    H^* (G, Hom(M, M))
  $
  and $xi in I_G (M)$.
]

#proposition[
  Let $G$ be a finite group, $M$ a finitely generated $k G$-module, and $H$ a
  subgroup. For any $x in G$, we have
  $
    iota_H (X_H (M)) = iota_(x H x^(-1)) (X_(x H x^(-1)) (M))
  $
] <prop:conjugate-variety>

#proof(closed: false)[
  #exercise(closed: true)[
    Prove the proposition.
  ] <exc:conjugate-variety>
]

#proposition[
  Let $G$ be a finite group, $H$ a subgroup, and $M$ a finitely generated
  $k H$-module. Let $M "↑"_H^G$ denote the induced $k G$-module. Then
  $
    X_G (M "↑"_H^G) = iota_H (X_H (M)).
  $
] <prop:induced-variety>

#proof[
  As noted at the beginning of this section,
  $
    iota_H (X_H (M)) = V(res^(-1) (I_H (M))),
  $
  so it suffices to show that
  $
    I_G (M "↑"_H^G) = res^(-1) (I_H (M)).
  $
  To see this, note, as in the proof of Proposition~@prop:variety-subgroup, that
  the isomorphism
  $
    Ext^*_G (M "↑"_H^G, M "↑"_H^G) ≅ Ext^*_H (M "↑"_H^G, M)
  $
  implies that $rho in I_G (M "↑"_H^G)$ if and only if some power of $res rho$
  kills the right hand side. However, viewed as an $H$-module, $M "↑"_H^G$
  contains $M$ as a direct summand, so it follows that any such
  $res rho in I_H (M)$. By Corollary~@cor:radical-annihilator, it follows from
  $res rho in I_H (M)$ that some power kills $Ext^*_H (M "↑"_H^G, M)$ so we
  obtain
  $
    rho in I_G (M "↑"_H^G) <==> res rho in I_H (M)
  $
  as required.
]

== Relations with elementary abelian $p$-subgroups <sec:varieties-elementary>

For any elementary abelian $p$-subgroup#idx(
  "elementary abelian p-subgroup",
  display: [elementary abelian $p$-subgroup],
) $E$ of $G$,
$
  H(E) slash rad(H(E)) ≅ k[xi_1, dots, xi_d]
$
is a polynomial ring. Indeed, for $p = 2$, $H(E) = H^* (E, k)$ is already a
polynomial ring, while for $p > 2$, since $H^* (E, k)$ is a polynomial ring
tensored with an exterior algebra, every element of even degree which is not in
the polynomial ring has square 0. Thus, we may view $X_E = |spec(H(E))|$ as
affine $d$-space over $k$. Moreover, $Im res_(G -> E)$ modulo its radical is a
subring of a domain, so $iota_E (X_E) = |spec(H(G) slash Ker res)|$ is much
easier to deal with.

#theorem(title: [Alperin–Avrunin–Evens])[
  Let $G$ be a finite group, $k$ a field of characteristic $p$ and $M$ a
  finitely generated $k G$-module. Then
  $
    X_G (M) = union.big_(E <= G \ E "elem ab" p"-gp") iota_E (X_E (M)).
  $
] <th:alperin-avrunin-evens>

(See Alperin#idx("Alperin") and Evens (@bib:Alperin1982) and Avrunin#idx(
  "Avrunin",
) (@bib:Avrunin1981). The statement of the Theorem was suggested to Alperin and
Evens by Serre#idx("Serre").)

#proof[
  Fix a $p$-Sylow subgroup $P$ of $G$. Since every elementary abelian
  $p$-subgroup is conjugate to a subgroup of $P$, we may restrict attention to
  such $E$ by Proposition~@prop:conjugate-variety. Moreover, by
  Proposition~@prop:sylow-variety, it suffices to prove the theorem for $P$, so
  we assume $G$ is a $p$-group.

  Since $iota_E (X_E (M)) = V(res^(-1) (I_E (M)))$ and since
  $V(frak(a) ∩ frak(b)) = V(frak(a)) union V(frak(b))$, we may rewrite the
  desired conclusion
  $
    I_G (M) = inter.big_(E <= G \ E "elem ab" p"-gp") res^(-1) (I_E (M)).
  $
  $X_G (M)$ contains the union by Proposition~@prop:variety-subgroup, so it
  suffices to prove the opposite inclusion. In terms of ideals, we want to show
  that $I_G (M)$ contains the intersection of ideals on the right, i.e. we want
  to show the following: if for each $E$ some power of $res_E (xi)$ annihilates
  $Ext^*_E (M, M)$, then some power of $xi$ annihilates $Ext^*_G (M, M)$. If the
  $p$-group $G$ is elementary abelian, the conclusion is obvious. Otherwise,
  every elementary abelian subgroup is contained in a maximal subgroup $H$ so we
  may assume for each such $H$ that some power of $res_H (xi)$ annihilates
  $Ext^*_H (M, M)$.

  For each maximal subgroup $H$, we have the LHS spectral sequence
  $
    H^* (G slash H, Ext^*_H (M, M)) => Ext^*_G (M, M)
  $
  as a module over the spectral sequence
  $
    H^* (G slash H, H^* (H, ZZ)) => H^* (G, ZZ).
  $
  Such a spectral sequence may be derived along with all the requisite
  multiplicative structures by mimicking the construction we used for the
  original Lyndon–Hochschild–Serre spectral sequence in Section~@sec:lhs.
  However, in our case, this is not necessary since we may use the fact that
  $
    Ext^*_G (M, M) = H^* (G, Hom(M, M)).
  $
  Since $H$ is maximal, $G slash H$ is cyclic of order $p$, and the $E_2$-term
  has a particularly simple multiplicative structure. Namely, write
  $G slash H = P$ and choose $beta$ generating
  $H^2 (P, ZZ) = Hom(P, QQ slash ZZ)$. Put $N = Hom(M, M)$. Since $beta$ is a
  universal cycle (i.e. $d_r beta = 0$ for all $r$), multiplication by $beta$
  induces a homomorphism $phi_r : E_r^(*,*) (N) -> E_r^(*+2,*) (N)$ for each
  $r >= 2$. Let $beta_H = inf beta in H^2 (G, ZZ)$, so $H = Ker beta_H$.

  #lemma(title: [Quillen–Venkov#idx("Quillen")#idx("Venkov")])[
    $
      phi_r^(s,*) : E_r^(s,*) (N) -> E_r^(s+2,*) (N)
    $
    is an epimorphism for all $s >= 0$ and is an isomorphism for $s >= r$. As a
    consequence $F^(s+2) Ext^*_G (M, M) = beta_H F^s Ext^*_G (M, M)$.
  ] <lem:quillen-venkov>

  #proof[
    The assertions about $phi_r$ follow by checking on elements. They are true
    in $E_2$ by the known behaviour of multiplication for cohomology of cyclic
    groups. (The fact that we only obtain an epimorphism for $s = 0$ is due to
    the fact that $H^0 (P, A) = A^P$ while $H^2 (P, A) = A^P slash T A$.)
    Suppose $xi^(s+2,q) in E_r^(s+2,q)$. Choose
    $tilde(xi)^(s+2,q) in E_(r-1)^(s+2,q)$ representing it. By induction, we may
    assume $tilde(xi)^(s+2,q) = beta tilde(xi)^(s,q)$. To show $phi_r$ is an
    epimorphism, it suffices to show that $d_(r-1) tilde(xi)^(s,q) = 0$.
    However,
    $
      phi_(r-1) (d_(r-1) tilde(xi)^(s,q)) = beta d_(r-1) tilde(xi)^(s,q)
      = d_(r-1) beta tilde(xi)^(s,q) = d_(r-1) tilde(xi)^(s+2,q) = 0.
    $
    Since $d_(r-1) tilde(xi)^(s,q) in E_(r-1)^(s+r-1,q-r+2)$, we are in the
    range in which $phi_(r-1)$ is an isomorphism, so the conclusion follows. The
    argument showing $phi_r$ is a monomorphism for $s >= r$ is similar, and is
    left as an exercise for the reader.

    The last assertion follows by examining the $E_∞$-term. For a fixed total
    degree $n$, we may proceed by decreasing induction on $s$. Since
    $
      F^(n+2) H^(n+2) = E_∞^(n+2,0) = beta E_∞^(n,0) = beta_H F^n H^n,
    $
    we can start the induction. However, a similar calculation for each
    $
      F^(s+2) H^(n+2) slash F^(s+3) H^(n+2) = E_∞^(s+2,n-s)
    $
    allows us to go from $s$ to $s + 1$ where we can assume the result.

    This completes the proof of the lemma.
  ]

  To continue with the proof of the theorem, let some power of
  $zeta = res_H (xi) in H(H, k)$ annihilate $Ext^*_H (M, M)$. We may identify
  $zeta$ with an element of
  $
    H^0 (G slash H, H^* (H, k)) = E_2^(0,*) (k).
  $
  However, if $A$ is any $G slash H$-ring (e.g. $H^* (H, k)$) and $B$ is a
  compatible $G slash H$-module (e.g. $Ext^*_H (M, M)$), then the pairing
  $
    H^0 (G slash H, A) ⊗ H^s (G slash H, B) -> H^s (G slash H, B)
  $
  is obtained simply by multiplication by invariant elements at the cochain
  level. Hence, for each $s >= 0$, $H^s (G slash H, Ext^*_H (M, M)) = E_2^(s,*)$
  is annihilated by some power of $zeta$. Since $zeta$ is a universal cycle
  ($zeta = res xi$ for $xi in H(G, k)$), some power of $zeta$ annihilates
  $E_∞^(s,*)$. Taking $s = 0$, we have
  $
    xi^i (Ext^*_G (M, M) slash F^1 Ext^*_G (M, M)) = 0
  $
  for some $i > 0$, and taking $s = 1$, we have
  $
    xi^j (F^1 Ext^*_G (M, M) slash F^2 Ext^*_G (M, M)) = 0
  $
  for some $j > 0$. It follows that
  $
    xi^(i+j) Ext^*_G (M, M) subset.eq F^2 Ext^*_G (M, M)
    = beta_H Ext^*_G (M, M)
  $
  by the lemma. By Serre's Theorem (Theorem~@th:serre), choose maximal subgroups
  $H_1, dots, H_n$ such that
  $
    beta_1 beta_2 dots beta_n = 0
  $
  where $beta_i = beta_(H_i)$. Starting with $H = H_1$ above, we can find
  successive powers such that
  $
    xi^(m_1) Ext^*_G (M, M) & subset.eq beta_1 Ext^*_G (M, M) \
    xi^(m_2 + m_1) Ext^*_G (M, M) & subset.eq xi^(m_2) beta_1 Ext
    = beta_1 xi^(m_2) Ext subset.eq beta_1 beta_2 Ext \
    & dots.v \
    xi^(m_n + dots.c + m_1) Ext^*_G (M, M) & subset.eq dots.c subset.eq
    beta_1 dots beta_n Ext^*_G (M, M) = 0
  $
  as required.

  _Remark._ The Quillen–Venkov Lemma was originally stated in Quillen and Venkov
  (@bib:Quillen1972) for $M = k$, and in terms of the action of $H^* (P, FF_p)$
  on the spectral sequence. In that case, we may take $beta_H = delta alpha_H$
  for some $alpha_H in H^1 (G, FF_p) = Hom(G, FF_p)$ with kernel $H$. For
  $p = 2$, the conclusion in fact holds with $alpha_H$ replacing $beta_H$ and we
  obtain $F^(s+1) Ext^* (M, M) = alpha_H F^s Ext^* (M, M)$. We leave it to the
  reader to fill in the details.
]

#exercise[
  Show $phi_r$ is a monomorphism for $s >= r$ in the Quillen–Venkov Lemma.
] <exc:quillen-venkov-mono>

#exercise[
  For $p = 2$, show that
  $
    Ker res_(G -> H) = F^1 H^* (G, k) = alpha_H H^* (G, k).
  $
] <exc:kernel-restriction>

The case $M = k$ is the following theorem of Quillen#idx("Quillen")
(@bib:Quillen1971a, @bib:Quillen1971b).

#corollary(title: [Quillen])[
  Let $G$ be a finite group, and $k$ a field of characteristic $p$. Then
  $
    X_G = union.big_(E <= G \ E "elem ab" p"-gp") iota_E (X_E)
  $
  Also,#idx(
    "elementary abelian p-group, rank of",
    display: [elementary abelian $p$-group, rank of],
  )
  $
    dim X_G = max_(E <= G \ E "elem ab" p"-gp") dim X_E
    = max_(E <= G \ E "elem ab" p"-gp") rank(E).
  $
] <cor:quillen>

#proof[
  Recall that $dim X_G$ is the dimension#idx("dimension") of $H(G)$ or
  $H(G) slash rad(H(G))$. The first assertion follows immediately from the
  theorem. The second assertion follows if we can show that
  $dim iota_E (X_E) = dim X_E$. However, as noted earlier, $H(E)$ is a finite
  module over $Im res_(G -> E)$ so they have the same Krull dimension#idx(
    "Krull dimension",
  ).
]

#corollary[
  Let $G$ be a finite group, and $k$ a field of characteristic $p$.
  $xi in H^* (G, k)$ is nilpotent if and only if $res_E xi$ is nilpotent for
  every elementary abelian $p$-subgroup $E$ of $G$.
] <cor:nilpotent>

#proof[
  For $p = 2$ or for elements of even degree, this is just a restatement of the
  formula for $I_G (M)$ in the case $M = k$. If $p$ is odd, elements of odd
  degree are always nilpotent anyway.
]

== Complexity <sec:complexity>

Let $k$ be a field of characteristic $p$, $G$ a finite group, and $M$ a finitely
generated $k G$-module. We define the _complexity_#idx("complexity") of the
module $M$ by#idx(
  "c x_G (M): complexity of M",
  display: [$c x_G (M)$: complexity of $M$],
  sort: "cxgm",
)#sidx($c x_G (M)$, "cx_G(M)", desc: [complexity of $M$], sort: "052")
$
  c x_G (M) = dim X_G (M) = dim H(G) slash frak(a)_G (M)
  = dim H(G) slash I_G (M).
$

#theorem[
  The complexity of $M$ is zero if and only if $M$ is $k G$-projective#idx(
    "projective module",
  ).
] <th:complexity-zero>

#proof[
  If $M$ is $k G$-projective, then $Ext^n_(k G) (M, M) = 0$ for $n > 0$ so
  $frak(a)_G (M) = H^+$, the maximal ideal of elements of positive degree.
  Hence,
  $
    |spec H(G) slash frak(a)_G (M)|
  $
  is a point, and its dimension is 0.

  Conversely, suppose $c x_G (M) = 0$. Then, $H(G) slash frak(a)_G (M)$ is a
  noetherian ring of dimension 0, so it is artinian, and hence finite
  dimensional over $k$. (See Atiyah and Macdonald (@bib:Atiyah1969, Chapter~8).)
  If $N$ is a finitely generated $k G$-module, $Ext^*_(k G) (M, N)$ is a finite
  module over $H(G, k)$. However, by Proposition~@prop:annihilator,
  $frak(a)_G (M)$ kills $Ext^*_(k G) (M, N)$, so the latter is a finite module
  over $H(G) slash frak(a)_G (M)$. It follows that there is an $n$ such that
  $Ext^r_(k G) (M, N) = 0$ for $r >= n$. In principle, $n$ could depend on $N$,
  but since there are only finitely many simple $k G$-modules, we can certainly
  choose a single $n$ to work for such $N$. Since any finitely generated
  $k G$-module $N$ has a filtration with simple factors, it follows that
  $Ext^r_(k G) (M, N) = 0$ for $r >= n$ for each such $N$. From this we may
  conclude in turn that $Ext^1_(k G) (M, N) = 0$ for every finitely generated
  $k G$-module $N$, i.e. $M$ is $k G$-projective. For, consider the short exact
  sequence
  $
    0 -> C -> k G ⊗ N -> k G ⊗_(k G) N = N -> 0.
  $
  Since
  $
    Ext^n_(k G) (M, k G ⊗ N) ≅ Ext^n_(k G) (M, Hom(k G, N))
    ≅ Ext^n_k (M, N) = 0,
  $
  for $n > 0$, we obtain
  $
    Ext^n_(k G) (M, N) ≅ Ext^(n+1)_(k G) (M, C)
  $
  for $n >= 1$. Hence, the vanishing of $Ext^n_(k G) (M, -)$ for any positive
  $n$ implies its vanishing for $n = 1$.
]

The following result of Chouinard#idx("Chouinard") (@bib:Chouinard1976), which
in some sense started the whole thing, is an immediate consequence of the above
theorem and Theorem~@th:alperin-avrunin-evens.

#corollary(title: [Chouinard])[
  Let $G$ be a finite group, $k$ a field and $M$ a finitely generated
  $k G$-module. Then $M$ is projective if and only if its restriction to every
  elementary abelian $p$-subgroup is projective.
] <cor:chouinard>

Complexity may be defined somewhat more directly. Alperin's#idx("Alperin")
original approach ((Alperin @bib:Alperin1977) or (Alperin and Evens
@bib:Alperin1981)) was to consider the rate at which $dim Ext^n (M, N)$ grows.
One way to relate this to what we did above is to consider the Poincaré function
of a module. If $X$ is a graded vector space defined for non-negative degrees
and finite dimensional in each degree, call
$
  P(t) = sum_n dim_k X_n t^n
$
the Poincaré series#idx("Poincaré series") for $X$. If $X$ is a finitely
generated commutative graded $k$-algebra, then it is possible to show that the
Poincaré series for $X$ is a rational function of the form
$
  g(t) slash (1 - t^(j_1)) (1 - t^(j_2)) dots (1 - t^(j_d))
  = h(t) slash (1 - t)^d
$
where $g(t) in ZZ[t]$ and $h(t)$ is a rational function in $ZZ(t)$ with $h(1)$
defined and not 0. (The argument is a variant of the proof of the Hilbert Basis
Theorem. See Benson (@bib:Benson1984, Proposition~1.8.2).) If such is the case,
then it is not hard to see that the function $f(n) = dim_k X_n$ grows at the
rate $n^(d-1)$ in that
$
  f(n) < C n^(d-1) wide "for some constant" C
$
and the same is not true for any lesser power of $n$. In addition, one can show
that $d$ is just the Krull dimension#idx("Krull dimension")#idx("dimension") of
the ring $X$. Here is a rough outline of the argument. If $d'$ is the Krull
dimension of $X$, then, by the Noether Normalization Lemma#idx(
  "Noether Normalization Lemma",
) (Atiyah and Macdonald @bib:Atiyah1969, Chapter~5, Exercise~16), we may choose
a set of $d'$ homogeneous elements which generate a polynomial subring $R$ such
that $X$ is a finite module over $R$. It follows by standard ring theory that
$X$ and $R$ have the same Krull dimension. It is also not hard to see that they
have the same growth rate#idx("growth rate"). However, the Krull dimension of
the polynomial ring is $d'$, and its Poincaré function has the form
$
  1 slash (1 - t^(j'_1)) (1 - t^(j'_2)) dots (1 - t^(j'_(d')))
  = h'(t) slash (1 - t)^(d')
$
where $h'(1) != 0$.

Suppose now that $Y$ is a graded finitely generated $X$-module. It also has a
Poincaré function which is rational as above but generally with a different $d$
and a different growth rate. $Y$ is a module over $X slash "ann"(Y)$ so it is
not hard to see that the growth rate for $Y$ is bounded by the growth rate for
$X slash "ann"(Y)$. (The growth rate of the middle term of a short exact
sequence is the maximum of the growth rates of the other terms.) On the other
hand, if ${y_1, y_2, dots, y_r}$ is a set of homogeneous generators of $Y$ as an
$X$-module, then the homomorphism $X -> Y ⊕ Y ⊕ dots.c ⊕ Y$ defined by
$
  x |-> (x y_1, x y_2, dots, x y_r)
$
imbeds $X slash "ann"(Y)$ in a direct sum of copies of $Y$ and so the growth
rate of $X slash "ann"(Y)$ is bounded by that of $Y$. Hence, the growth rate of
$Y$ is the same as the growth rate of $X slash "ann"(Y)$ which is its Krull
dimension.

We may now apply this reasoning to the case $X = H(G)$ and
$Y = Ext^*_(k G) (M, M)$ for $M$ a finitely generated $k G$-module. Thus, we see
that $dim_k Ext^n_(k G) (M, M)$ grows at the rate $n^(d-1)$ where $d$ is the
complexity of $M$. Similarly, if $N$ is any finitely generated $k G$-module, it
follows that $dim_k Ext^n_(k G) (M, N)$ grows _at most_ at the rate $n^(d-1)$.

#theorem[
  If $M$ is a finitely generated $k G$-module of complexity $d$, then for every
  finitely generated $k G$-module $N$, $dim_k Ext^n_(k G) (M, N)$ grows at most
  at the rate $n^(d-1)$, and it grows at exactly that rate for $N = M$.
  Moreover, $dim_k Ext^n_(k G) (M, S)$ grows exactly at the rate $n^(d-1)$ for
  at least one simple $k G$-module $S$.
] <th:complexity-growth>

#proof(closed: false)[
  #exercise(closed: true)[
    Prove Theorem~@th:complexity-growth.
  ] <exc:complexity-growth>
]

The following is a special case of a result proved at the end of
Section~@sec:tensor-product-theorem, but it can be proved directly by making use
of an argument of Eisenbud#idx("Eisenbud") (@bib:Eisenbud1980). (See also
Alperin and Evens (@bib:Alperin1981, Section~3).)

#proposition[
  Let $G$ be a finite group and $M$ a finitely generated $k G$-module.
  $c x_G (M) = 1$ if and only if $M$ is not projective, and $M$ has a periodic
  projective resolution.
] <prop:complexity-one>

#proof[
  If $M$ is not projective and has a periodic projective resolution, then
  $dim_k Ext^n_(k G) (M, M)$ is bounded, so its growth rate is smaller than
  $n^0$. Thus, $c x_G (M) = d <= 1$. Since $d = 0$ implies that $M$ is
  projective, we must have $d = 1$.

  Conversely, suppose $M$ has complexity 1. If we decompose $M$ as a sum of
  indecomposable submodules, we can presume that $M = M' ⊕ P$ where $P$ is
  projective and $M'$ has no non-trivial projective summands. It suffices to
  prove $M'$ has a periodic resolution, i.e. we may assume to start with that
  $M$ has no non-trivial projective summands.

  By Proposition~@prop:annihilator, for each finitely generated $N$,
  $Ext^*_(k G) (M, N)$ is a finite module over $H(G) slash frak(a)_G (M)$. That
  ring has dimension 1 by hypothesis, so, by the Noether Normalization Lemma
  (Atiyah and Macdonald @bib:Atiyah1969, Chapter~5, Exercise~16), each
  $Ext^*_(k G) (M, N)$ is a finite module over a polynomial subring $k[chi]$ of
  $H(G)$. By the structure theorem for finitely generated modules over a
  principal ideal domain, it follows that multiplication by $chi$ is an
  isomorphism $Ext^n_(k G) (M, N) -> Ext^(n+j)_(k G) (M, N)$ for all $n > n_0$,
  where $j = deg chi$ and $n_0$ is chosen sufficiently large. $n_0$ depends in
  general on $N$, but if we restrict attention to the finite collection of
  _simple_ $k G$-modules $N$, we can choose one $n_0$ which works for all.

  Let $Y -> k$ be a projective resolution, and let $P -> M$ be the minimal
  projective resolution#idx("minimal resolution"). Note that
  $Y ⊗ P -> k ⊗ M ≅ M$ is also a projective resolution. Thus, we can choose a
  $G$ map of complexes
  $
    Delta : P -> Y ⊗ P.
  $
  It is easy to check that the cup product pairing
  $
    H^* (G, k) ⊗ Ext^*_(k G) (M, N) -> Ext^*_(k G) (M, N)
  $
  is induced from $Delta$ through
  $
    Hom_(k G) (Y, k) ⊗ Hom_(k G) (P, N)
    -> Hom_(k(G times G)) (Y ⊗ P, N) -> Hom_(k G) (P, N).
  $
  Let $f : Y_j -> k$ be a cocycle representing $chi in H^j (G, k)$, and let
  $Phi = (f ⊗ Id) ∘ Delta : P -> P$. $Phi$ is a map of complexes which _lowers_
  degree by $j$. Let $Phi_n : P_(n+j) -> P_n$ denote the appropriate component
  of $Phi$. Then one may check that the dual map
  $
    Phi^n : Hom_(k G) (P_n, N) -> Hom_(k G) (P_(n+j), N)
  $
  induces cup product by $chi$ from $Ext^n_(k G) (M, N)$ to
  $Ext^(n+j)_(k G) (M, N)$. Since we have assumed $P -> M$ is minimal and $N$ is
  simple, it follows that the Homs are identical with the Exts, so $Phi^n$ is an
  isomorphism for all simple $N$ and all $n$ sufficiently large. It follows
  readily from this that $Phi_n : P_(n+j) -> P_n$ is an isomorphism for $n$
  sufficiently large. Since the $Phi_n$ form a map of complexes, it follows that
  the minimal resolution $P -> M$ is periodic from some point on. However, by
  Exercise~@exc:minimal-resolution-uniqueness, this implies that it is periodic
  in general since $M$ has no non-trivial projective summands.
]

It is not too hard to see that a non-projective module $M$ without projective
summands has a periodic projective resolution if and only if its minimal
resolution is periodic. Such a module is called _periodic_#idx(
  "periodic module",
).
