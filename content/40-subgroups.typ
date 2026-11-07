#import "main-defs.typ": Ext, Hom, Id, Im, Ker, QQ, ZZ, cor, idx, res, sidx
#import "statements.typ": (
  corollary, exercise, multline, proof, proposition, theorem,
)
#import "diagrams/40-subgroups.typ": integral-square, pushout-square
#import "diagrams/40-transfer.typ": connecting-square

= Relations to cohomology of subgroups <ch:subgroups>

== Restriction and the Eckmann–Shapiro Lemma <sec:restriction>

Let $G$ be a group and $H$ a subgroup. If $A$ is a $k G$-module, it is also a
$k H$-module by restriction, and by functoriality there is an induced map
$H^* (G, A) -> H^* (H, A)$ which is usually called _restriction_#idx(
  "restriction",
) and denoted $res_(G -> H)$#idx(
  "res: restriction",
  display: [$res_(G -> H)$: restriction],
  sort: "res: restriction",
)#sidx($res_(G -> H)$, "res_(G->H)", desc: [restriction], sort: "047"). If
$X -> k$ is a $k G$-projective resolution, since $k G$ is $k H$-free, $X -> k$
is also a $k H$-projective resolution. Hence, restriction is induced from the
inclusion
$
  Hom_G (X, A) -> Hom_H (X, A).
$
This observation simplifies many proofs which were originally done in a very
cumbersome manner using the bar resolution.

If $g in G$, there is a map
$
  g^* : Hom_H (X, A) -> Hom_(g H g^(-1)) (X, A)
$
defined by $g^* (f)(x) = g f(g^(-1) x)$. (The reader should check that
$
  g^* (f)(g h g^(-1) x) = g h g^(-1) g^* (f)(x)
$
for $h in H$ and $x in X$.) This induces a morphism
$
  g^* : H^* (H, A) -> H^* (g H g^(-1), A).
$
(In fact, $g^* = (phi, f)^*$ where $phi : g H g^(-1) -> H$ is defined by
$phi(h') = g^(-1) h' g$ and $f : A -> A$ is defined by $f(a) = g a$. See
Section~@sec:definitions.) It is easy to check that $(g_1 g_2)^* = g_1^* g_2^*$,
so in particular if $H$ is normal in $G$, an action of $G$ on $H^* (H, A)$ is
induced. It is clear from the definitions that in the normal case $h^* = Id$ for
$h in H$, i.e. $H$ acts trivially on $H^* (H, A)$ so that the latter is actually
a $k(G slash H)$-module. In particular, if $G = H$, we have the following
proposition.

#proposition[
  $G$ acts trivially on $H^* (G, A)$.
] <prop:trivial-action>

Let $G$ be a group, $H$ a subgroup, and $A$ a $k H$-module. Consider
$
  k G ⊗_(k H) A
$
where _in this case only_ we treat $k G$ as a _right_ $k H$-module by
multiplying on the right by elements of $H$ and we use the usual tensor product
of a right module and a left module. Let $G$ act on $k G ⊗_(k H) A$ by
$g(x ⊗ a) = g x ⊗ a$. The resulting $k G$-module is called the _induced
module_#idx("induced module")#idx(
  "kG ⊗kH A: induced module",
  display: [$k G ⊗_(k H) A$: induced module],
  sort: "kg tensor kh a: induced module",
)#sidx($k G ⊗_(k H) A$, "kG⊗_(kH)A", desc: [induced module], sort: "054").
Similarly, we define the _coinduced module_#idx("coinduced module")#idx(
  "HomkH(kG, A): coinduced module",
  display: [$Hom_(k H) (k G, A)$: coinduced module],
  sort: "hom: coinduced module",
)#sidx(
  $Hom_(k H) (k G, A)$,
  "Hom_(kH)(kG,A)",
  desc: [coinduced module],
  sort: "035",
) to be
$
  Hom_(k H) (k G, A)
$
where here $H$ acts on $k G$ on the left as usual, and we let $G$ act on
$Hom_(k H) (k G, A)$ by $(g f)(x) = f(x g)$. Note that in either case we need to
have $G$ and $H$ act on _opposite_ sides of $k G$ so that the two actions will
_commute_. Switching from right modules to left modules by means of the inverse
map will not deal with that problem.

#proposition[
  If $(G : H) < infinity$ then there is a natural isomorphism of $k G$-modules
  $
    k G ⊗_(k H) A ≅ Hom_(k H) (k G, A)
  $
] <prop:induced-coinduced>

We shall sometimes use the notation $A scripts(arrow.t)_H^G$#idx(
  "A up H G",
  display: [$A scripts(arrow.t)_H^G$],
  sort: "arrow a h g",
)#sidx($A scripts(arrow.t)_H^G$, "A^G_H", sort: "004") to denote either module
in the case of finite index.

#proof[
  Let $T$ be a set of left coset representatives of $H$ in $G$. Define a map
  $Hom_(k H) (k G, A) -> k G ⊗_(k H) A$ by $f |-> sum_(t in T) t ⊗ f(t^(-1))$.
  Similarly, define a map $k G ⊗_(k H) A -> Hom_(k H) (k G, A)$ by
  $sum_(t in T) t ⊗ a_t |-> f$ where $f(h t^(-1)) = h a_t$. (Note that each
  element of $k G ⊗_(k H) A$ is uniquely representable in the given form, and
  ${t^(-1) | t in T}$ is a set of right coset representatives.) It is easy to
  check that these are $G$-homomorphisms and they are clearly inverses.
]

For $A$ a $k H$-module, define
$
  j : Hom_(k H) (k G, A) -> A = Hom_(k H) (k H, A)
$
by $j(f) = f(1)$. (In effect, $j$ just restricts $f$ to $k H$.) It is easy to
check that $j$ is a $k H$-homomorphism. Let $iota : H -> G$ denote the
inclusion.

#proposition(title: [Eckmann–Shapiro])[
  #idx("Eckmann")For $H$ a subgroup of $G$ and $A$ a $k H$-module, with the
  notation as above,
  $
    j^* res_(G -> H) = (iota, j)^* : H^* (G, Hom_H (k G, A)) -> H^* (H, A)
  $
  is an isomorphism.#idx(
    "Eckmann–Shapiro lemma",
    at: <prop:eckmann-shapiro>,
  )#idx("Shapiro’s Lemma", at: <prop:eckmann-shapiro>)
] <prop:eckmann-shapiro>

#proof[
  $(iota, j)$ induces
  $
    Hom_G (X, Hom_H (k G, A)) -> Hom_H (X, Hom_H (k H, A)) -> Hom_H (X, A)
  $
  which comes down to $F |-> f$, where $f(x) = F(x)(1)$, and it is clear what
  inverse to use.
]

The lemma was first stated by Eckmann (@bib:Eckmann1953), but it seems to have
been discovered independently by others at about the same time. Hearsay has it
that Weil attributed the result to Arnold Shapiro, who was embarrassed to have
his name attached to what seemed such a minor result. Given its wide use, he may
have thought better of it later. The result, like Schur's Lemma and similar
results, seems to have an importance which belies its seeming superficiality.

There are several other Eckmann–Shapiro type lemmas. First, the homology version
asserts that $H_* (G, k G ⊗_(k H) A) ≅ H_* (H, A)$ for every $H$-module $A$.
Moreover, one can do the transition using the first variable in Ext to conclude
that
$
  Ext_(k G) (k G ⊗_(k H) M, N) ≅ Ext_(k H) (M, N)
$
for every $k H$-module $M$ and $k G$-module $N$. In particular,
$
  H^* (H, A) ≅ Ext_(k G)^* (k G ⊗_(k H) k, A)
$
for every $k G$-module $A$. (Similar remarks apply for homology and Tor.)

#exercise[
  Let $G$ be a group and $H$ a subgroup. Define
  $
    phi : g H g^(-1) -> H & wide "by" && quad phi(h') = g^(-1) h' g \
               f : A -> A & wide "by" && quad f(a) = g a.
  $
  + Show that $f(phi(h') a) = h' f(a)$.
  + Show that $g^* = (phi, f)^* : H^* (H, A) -> H^* (g H g^(-1), A)$.
  Hint: Choose a $k G$-projective resolution $X -> k$ so that it is also a $k H$
  and $k(g H g^(-1))$-projective resolution. Define $Phi : X -> X$ by
  $Phi(x) = g^(-1) x$ and show that $Phi(h' x) = phi(h') Phi(x)$.
] <exc:conjugation-isomorphism>

#exercise[
  Let $H$ and $K$ be groups which share a common subgroup $A$. A _free product
  with amalgamated subgroup_#idx("free product with amalgamation")#idx(
    "amalgamated subgroup",
  ) is a group $G = K *_A H$ containing isomorphic copies of $H$ and $K$ in such
  a way that the diagram
  #pushout-square
  presents $G$ as a pushout. We have obvious maps
  #integral-square
  Assume (Swan @bib:Swan1969) that the sequence
  $
    0 -> ZZ(G slash A) arrow.r^iota ZZ(G slash H) ⊕ ZZ(G slash K)
    arrow.r^kappa ZZ -> 0
  $
  is exact, where $iota(x) = (iota'(x), -iota''(x))$ and
  $kappa(x', x'') = epsilon'(x') + epsilon''(x'')$. Using an appropriate
  Eckmann–Shapiro Lemma, derive a Mayer–Vietoris sequence#idx(
    "Mayer–Vietoris sequence",
  )
  #multline(
    $0 -> M^G -> M^K ⊕ M^H -> M^A ->$,
    $H^1 (G, M) -> H^1 (H, M) ⊕ H^1 (K, M) -> H^1 (A, M) -> ...$,
  )
  and similarly for homology.
] <exc:free-product-amalgamation>

#exercise[
  Show that the short exact sequence in the previous exercise is exact. Here are
  some hints from Bieri (@bib:Bieri1976, Section 2). Choose generators
  ${x_p, t_q}$ for $H$ where ${t_q}$ generates $A$ and no $x_p in A$. Similarly,
  choose generators ${y_r, t_q}$ for $K$. Then ${x_p, t_q, y_r}$ generates $G$.
  To show $iota$ is a monomorphism, suppose $iota(x) = 0$, and in
  $x = (sum_(w in G) n_w w) overline(1)$ choose a $w$ of maximal length when
  expressed minimally in terms of the generators. Note that the last generator
  may be assumed to be either an $x_p$ or a $y_r$. To show
  $Ker kappa = Im iota$, argue as follows. Note that any element of
  $ZZ(G slash H)$ can be expressed as
  $u = (sum n_w w) overline(1) = (sum n_w (w - 1)) overline(1) + epsilon'(u)
  overline(1)$. Use the fact that $w |-> w - 1$ is a derivation#idx(
    "derivation",
  ) to express the first part as a linear combination of the $y_r - 1$ with
  coefficients in $ZZ G$. Repeat for $ZZ(G slash K)$, and consider an
  appropriate sum for $ZZ(G slash A)$.
] <exc:free-product-exactness>

== Transfer or corestriction <sec:transfer>

Let $G$ be a group, $H$ a subgroup of finite index, and $M$ a $k G$-module. Let
$S$ be a set of left coset representatives of $H$ in $G$. If $X -> k$ is a
$k G$-projective resolution, then it is also a $k H$-projective resolution.
Define $T_(G slash H) : Hom_H (X, M) -> Hom_G (X, M)$ by
$
  T_(G slash H) (f) = sum_(s in S) s f.
$
Note that the result does not depend on the choice of coset representatives.
For, if $h in H$, we have
$
  (s h f)(x) = s h f(h^(-1) s^(-1) x) = s f(s^(-1) x)
$
since $f in Hom_H (X, M)$. It is not hard to see that $T_(G slash H)$ commutes
with the differentials in the two complexes so it induces a homomorphism
$
  cor_(H -> G) : H^* (H, M) -> H^* (G, M)
$
which is called _corestriction_#idx("corestriction")#idx(
  "cor: corestriction",
  display: [$cor_(H -> G)$: corestriction],
  sort: "cor: corestriction",
)#sidx($cor_(H -> G)$, "cor_(H->G)", desc: [corestriction], sort: "043") or
_transfer_#idx("transfer"). It is not hard to see that this morphism does not
depend on the $k G$-projective resolution. For homology, there is
correspondingly a morphism $H_* (G, M) -> H_* (H, M)$ induced by
$
  x ⊗ m |-> sum_(s in S') s x ⊗ s m
$
where $S'$ is a set of _right_ coset representatives. This map should probably
just be called _transfer_.

#proposition[
  If $H$ is a subgroup of $K$ and $K$ is a subgroup of $G$ with $H$ of finite
  index in $G$, then
  $
    cor_(H -> G) = cor_(K -> G) cor_(H -> K).
  $
] <prop:corestriction-composition>

#proof[
  Let $S$ be a set of left coset representatives of $H$ in $K$ and $R$ a set of
  left coset representatives of $K$ in $G$. Then the set of products $R S$ is a
  set of left coset representatives of $H$ in $G$. Calculating the corestriction
  with this set of coset representatives gives the result.
]

#proposition[
  If $H$ is a subgroup of $G$ of finite index and $M$ is a $k G$-module, then
  $
    cor_(H -> G) res_(G -> H) = (G : H) Id.
  $
] <prop:corestriction-restriction>

#proof[
  $T_(G slash H) (f) = sum_(s in S) s f = sum_(s in S) f = (G : H) f$.
]

#corollary[
  If $G$ is a finite group and $M$ is a $k G$-module, then for $n > 0$,
  $
    |G| H^n (G, M) = {0}.
  $
  If in addition $M$ is finitely generated as a $ZZ$-module, then $H^n (G, M)$
  is finite for $n > 0$.
] <cor:index-finite>

#proof[
  Apply the above formula with $H = 1$, and use $H^n (1, M) = 0$ for $n > 0$.
]

#proposition[
  Let $H$ be a subgroup of $G$ of finite index and let $A$ and $B$ be
  $k G$-modules. Then for $alpha in H^* (G, A)$ and $beta in H^* (H, B)$,
  $
    cor_(H -> G) (res_(G -> H) (alpha) beta) = alpha cor_(H -> G) (beta).
  $
] <prop:corestriction-product>

#proof[
  Let $X -> k$ be a $G$-projective resolution. Let $f in Hom_G (X, A)$ represent
  $alpha$ and $g in Hom_H (X, B)$ represent $beta$. Then $f in Hom_H (X, A)$
  where it represents $res alpha$. Through the diagonal action, we may view
  $X ⊗ X -> k$ as either a $G$-projective resolution or as an $H$-projective
  resolution. Then the identity map $X ⊗ X -> X ⊗ X$ may be used to compute
  products, where on the left the complex is viewed as a $G$ (similarly $H$)
  complex and on the right as a $G times G$ (similarly $H times H$) complex.
  With these assumptions, $f times g in Hom_H (X ⊗ X, A ⊗ B)$ represents
  $(res alpha) beta in H^* (H, A ⊗ B)$. Since $cor((res alpha) beta)$ is
  represented by $T_(G slash H) (f times g) = sum_s s(f times g)$, and since
  $s f = f$, it suffices to prove
  $
    s(f times g) = s f times s g
    wide "for" s in G, f in Hom_H (X, A), g in Hom_H (X, B).
  $
  This follows by direct calculation if we keep straight the assumptions about
  group actions and other definitions:
  $
    s(f times g)(x ⊗ y) & = s((f times g)(s^(-1) x ⊗ s^(-1) y)) \
                        & = s(f(s^(-1) x) ⊗ g(s^(-1) y))
                          = s f(s^(-1) x) ⊗ s g(s^(-1) y) \
                        & = (s f)(x) ⊗ (s g)(y) = ((s f) times (s g))(x ⊗ y).
  $

  Note that the above calculation may be extended to show that the rule
  $s(f g) = (s f)(s g)$ holds even if we carry the product back by a diagonal
  map to the resolution $X$.
]

The most important application of corestriction for finite groups is that it
allows us to relate the cohomology of $G$ to that of $H$ in the case $(G : H)$
and $|H|$ are relatively prime. (In that case $H$ is called a _Hall
subgroup_#idx("Hall subgroup") of $G$. The most interesting Hall subgroups are
the Sylow subgroups#idx("Sylow subgroup") for various primes.) Denote by
$H^n (G, M; m)$ the $m$-primary component#idx("primary component") of
$H^n (G, M)$. If $G$ is finite, and $|G| = m r$ where $(m, r) = 1$, then since
$H^n (G, M)$ is an $m r$ torsion group for $n > 0$, it is the direct sum of its
$m$-primary and $r$-primary components.

#proposition[
  If $H$ is a Hall subgroup of $G$ and $M$ is a $G$-module, then, for $n > 0$,
  $
    H^n (H, M) = Ker cor_(H -> G) ⊕ Im res_(G -> H)
  $
  where $Im res_(G -> H) ≅ H^n (G, M; |H|) = Im cor_(H -> G)$.
] <prop:hall-splitting>

#proof[
  Since $H^n (H, M)$ is $|H|$-torsion, it follows that
  $
    Im cor_(H -> G) subset.eq H^n (G, M; |H|).
  $
  Hence, we may restrict the formula
  $
    cor_(H -> G) res_(G -> H) = (G : H) Id
  $
  to $H^n (G, M; |H|)$ and on that group the right hand side is an isomorphism
  since $(G : H)$ is relatively prime to $|H|$. This gives the desired
  splitting.
]

We can go further in characterizing $Im res_(G -> H) ≅ H^n (G, M; |H|)$ in the
case of a Hall subgroup. For this we need a formula which tells us what happens
if we corestrict from a subgroup $H$ and then restrict back to another (possibly
the same) subgroup $K$. In that situation, the set of left cosets $G slash H$
may be viewed as a $K$ set and as such decomposes into disjoint orbits
$K overline(x)$ where $x$ ranges over an appropriate subset $D$ of
representatives in $G$. $D$ is called a set of _double coset representatives_,
and we have a decomposition $G = union.big_(x in D) K x H$ into disjoint subsets
$K x H$ called _double cosets_#idx("double coset"). The stabilizer of
$overline(x)$ in $K$ is ${k in K | k x H = x H} = K ∩ x H x^(-1)$. Hence,
$K overline(x) ≅ K slash K ∩ x H x^(-1)$ is a $K$-set. (Let
$k overline(x) <-> k(K ∩ x H x^(-1))$.) Let $S(x)$ be a complete set of left
coset representatives of $K ∩ x H x^(-1)$ in $K$, and let
$S = union.big_(x in D) S(x) x$ so that $S$ is a complete set of coset
representatives of $H$ in $G$.

Let $X -> k$ be a $k G$-projective resolution and let $f in Hom_H (X, M)$
represent $alpha in H^* (H, M)$. Then
$
  sum_(s in S) s f = sum_(x in D) (sum_(t in S(x)) t x f).
$
If we restrict now to $K$, we see that $sum_(t in S(x)) t x f$ represents
$
  cor_(K ∩ x H x^(-1) -> K) (x^* alpha).
$
We have now proved the following formula.

#theorem[
  Let $G$ be a group, $H$ a subgroup of finite index, and $K$ another subgroup.
  Let $D$ be a set of double coset representatives (so that
  $G = union.big_(x in D) K x H$ is a disjoint union.) Then for
  $alpha in H^* (H, M)$, we have#idx(
    "double coset formula for corestriction",
    at: <th:double-coset>,
  )
  $
    res_(G -> K) (cor_(H -> G) (alpha))
    & = sum_(x in D) cor_(K ∩ x H x^(-1) -> K)
    (res_(x H x^(-1) -> K ∩ x H x^(-1)) (x^* alpha)) \
    & = sum_(x in D) cor_(K ∩ x H x^(-1) -> K)
    (x^* (res_(H -> H ∩ x^(-1) K x) (alpha))).
  $
] <th:double-coset>

#corollary[
  Let $H$ be a Hall subgroup of $G$. Then $alpha in H^n (H, M)$ is in
  $Im res_(G -> H)$ if and only if
  $
    res_(H -> H ∩ x H x^(-1)) (alpha)
    = res_(x H x^(-1) -> H ∩ x H x^(-1)) (x^* alpha)
  $ <eq:stable>
  for every $x in D$ where $G = union.big_(x in D) H x H$ is a double coset
  decomposition.
] <cor:stable-elements>

Elements satisfying the condition @eq:stable are called _stable_#idx(
  "stable element",
).

#proof[
  Suppose $alpha = res_(G -> H) (beta)$. Then
  $
    x^* (alpha) = x^* (res_(G -> H) (beta)) = res_(G -> x H x^(-1)) (x^* beta)
    = res_(G -> x H x^(-1)) (beta)
  $
  by naturality and since $x in G$ acts trivially on $H^* (G, M)$. Restricting
  further to the common subgroup $H ∩ x H x^(-1)$ gives the desired condition
  for any $x in G$. Conversely, suppose $alpha in H^n (H, M)$ is stable. Then
  #multline(
    $cor_(H ∩ x H x^(-1) -> H)
    (res_(x H x^(-1) -> H ∩ x H x^(-1)) (x^* alpha))$,
    $= cor_(H ∩ x H x^(-1) -> H) (res_(H -> H ∩ x H x^(-1)) (alpha))
    = (H : H ∩ x H x^(-1)) alpha,$,
  )
  so using the double coset formula yields
  $
    res_(G -> H) cor_(H -> G) (alpha) = sum (H : H ∩ x H x^(-1)) alpha
    = (G : H) alpha.
  $
  Since $(G : H)$ is relatively prime to $|H|$, $m(G : H) equiv 1 mod |H|$ for
  an appropriate integer $m$, and it follows that $alpha in Im res_(G -> H)$.
]

Note that the validity of @eq:stable for all $x in D$ is equivalent to its
validity for all $x in G$.

As mentioned previously, the major application of these results is to the case
of a $p$-Sylow subgroup $P$ of a finite group $G$. Then, for $n > 0$,
$H^n (G, M; p)$ is isomorphic (under restriction) to the $k$-submodule of
$H^n (P, M)$ of stable elements. Unfortunately, it is usually quite difficult to
check stability, so this result is not as useful as it might appear to be. An
exception is the case $P$ is _abelian_ and $G$ acts _trivially_ on $M$.

#theorem[
  Let $G$ be a finite group, $M$ a trivial $G$ module, and $p$ a prime. Suppose
  the $p$-Sylow subgroups of $G$ are abelian, and let $P$ be one such Sylow
  subgroup. Then the set of stable elements of $H^n (P, M)$ is $H^n (P, M)^N$
  where $N = N_G (P)$ is the normalizer of $P$ in $G$.
] <th:stable-sylow>

This is a special case of a theorem of Swan#idx("Swan") (@bib:Swan1960b) which
generalizes the '2nd Theorem of Grün'#idx("Grün’s 2nd Theorem") (Hall
@bib:Hall1959, Theorem 14.4.5) in finite group theory. (Swan claimed originally
that the theorem holds for arbitrary coefficient modules, but that is wrong and
was corrected in Swan (@bib:Swan1962, Section 3).)

#proof[
  It is clear that every stable element is contained in $H^n (P, M)^N$. Suppose
  conversely that $alpha in H^n (P, M)^N$. Let $Q = P ∩ x P x^(-1)$, and
  consider $C = C_G (Q)$, the centralizer of $Q$ in $G$. Since both $P$ and
  $x P x^(-1)$ are $p$-Sylow subgroups of $C$, it follows that there is a
  $y in C$ such that $x P x^(-1) = y P y^(-1)$ whence $y^(-1) x in N$. By
  assumption $alpha$ is fixed by $(y^(-1) x)^*$ from which we conclude that
  $x^* (alpha) = y^* (alpha)$. However,
  $
    res_(y P y^(-1) -> Q) y^* (alpha) = y^* (res_(P -> Q) alpha)
    = res_(P -> Q) alpha
  $
  since $C$ acts trivially on $Q$. It follows that $alpha$ is stable for $x$.
]

#exercise[
  Let $|G|$ be invertible in $k$. Show that $H^n (G, A) = 0$ for $n > 0$ for all
  $k$-modules $A$. In particular, show that if $G$ is finite and $k$ is a field
  of characteristic 0, then $H^n (G, k) = 0$ for $n > 0$.
] <exc:invertible-order>

#exercise[
  Let $G$ be a finite group and $A$ a finite abelian group such that $|G|$ and
  $|A|$ are relatively prime. Show that every group extension $A -> U -> G$
  splits#idx("split group extension"). (This is a special case of the
  _Schur–Zassenhaus Theorem_#idx("Schur–Zassenhaus Theorem") which asserts the
  same thing without the assumption that $A$ is abelian. The general case
  follows fairly easily from the abelian case. See Mac Lane (@bib:MacLane1963,
  Chapter IV, Theorem 10.5).)
] <exc:schur-zassenhaus>

#exercise[
  Using the sequence $0 -> ZZ -> QQ -> QQ slash ZZ -> 0$, show that
  $H^2 (G, ZZ) ≅ Hom(G, QQ slash ZZ) ≅ Hom(G slash G', QQ slash ZZ)$.
] <exc:h2-hom-qz>

#exercise[
  Let $H$ be a subgroup of $G$ of finite index, and let
  $0 -> A' -> A -> A'' -> 0$ be a short exact sequence of $G$-modules. Show that
  the connecting homomorphisms#idx("connecting homomorphism") are consistent
  with corestriction, i.e.
  #connecting-square
  commutes.
] <exc:corestriction-connecting>

#exercise[
  Let $p$ be a prime and let $G = cal(S)_p$, the symmetric group#idx(
    "symmetric group, cohomology of",
  ) of degree $p$. Then each $p$-Sylow subgroup of $G$ is cyclic of order $p$.
  (One such is generated by the cycle $(1 thin 2 thin ... thin p)$.) Hence,
  $H^* (P, ZZ) ≅ ZZ[eta]$ where $deg eta = 2$ and $p eta = 0$. Show that
  $N_G (P) slash P ≅ (ZZ slash p ZZ)^*$ and it acts on $P ≅ ZZ slash p ZZ$ in
  the obvious way. Conclude that $H^* (cal(S)_p, ZZ; p) ≅ ZZ[eta^(p-1)]$.
] <exc:symmetric-sylow>
