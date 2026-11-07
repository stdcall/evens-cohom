#import "main-defs.typ": (
  CC, FF, Hom, Id, Ker, QQ, Tor, ZZ, cor, idx, inf, res, sidx, wr,
)
#import "statements.typ": (
  corollary, exercise, lemma, proof, proposition, theorem,
)
#import "diagrams/60-norm.typ": norm-diagram

= The norm map <ch:norm>

== Definition of the norm map <sec:norm-definition>

Let $G$ be a group and $H$ a subgroup of finite index. Let $Phi : G -> S wr H$
be the monomial representation#idx("monomial representation") defined in
Section~@sec:wreath-products. Here we can take $S = cal(S)(G slash H)$ or any
subgroup of $cal(S)(G slash H)$ which contains the image of
$pi : G -> cal(S)(G slash H)$ (the representation of $G$ as a group of
permutations of its left coset space $G slash H$). In particular, if $H$ is
normal in $G$, then that image is isomorphic to the factor group $G slash H$
itself.

If $alpha in H^* (H, k)$ is of even degree (but as in Section~@sec:odd-degree
not necessarily homogeneous), define#idx("norm")#idx(
  "N_(H->G)(alpha): norm",
  display: [$N_(H -> G) (alpha)$: norm],
  sort: "nhtog(alpha)",
)#sidx($N_(H -> G) (alpha)$, "N_(H->G)(alpha)", desc: [norm], sort: "021")
$
  N_(H -> G) (alpha) = Phi^* (1 wr alpha) in H^* (G, k).
$
If $alpha$ is homogeneous of degree $n$, then
$N_(H -> G) (alpha) in H^(n(G:H)) (G, k)$. This cohomology class is well
defined, since if we were to use another monomial representation $Phi'$
associated with another set $T'$ of left coset representatives,
$Phi' = iota_u Phi$ for an appropriate inner automorphism $iota_u$ of $S wr H$,
so $Phi'^* (1 wr alpha) = Phi^* (iota_u^* (1 wr alpha)) = Phi^* (1 wr alpha)$.
Clearly, $N_(G -> G) = Id$.

#theorem[
  Suppose $H$ is a subgroup of $G$ of finite index. $N_(H -> G)$ has the
  following properties.
  #enum(numbering: n => [(N#n)])[
    If $H$ is a subgroup of $K$ and $K$ is a subgroup of $G$, then for
    $alpha in H^* (H, k)$ of even degree,
    $
      N_(K -> G) (N_(H -> K) (alpha)) = N_(H -> G) (alpha).
    $
  ][
    If $alpha, beta in H^* (H, k)$ are of even degree, then
    $
      N_(H -> G) (alpha beta) = N_(H -> G) (alpha) N_(H -> G) (beta).
    $
  ][
    If $G = ⋃_(x in D) K x H$ is a double coset decomposition of $G$, then for
    $alpha in H^* (H, k)$ of even degree,
    $
      res_(G -> K) (N_(H -> G) (alpha))
      = product_(x in D) N_(K ∩ x H x^(-1) -> K)
      (res_(x H x^(-1) -> K ∩ x H x^(-1)) (x^* alpha))
    $
    where $product$ denotes the cup product operation and the order is
    irrelevant since everything is of even degree.
  ][
    If $H$ is normal in $G$, then
    $
      res_(G -> H) (N_(H -> G) (alpha)) = product_(y in G slash H) y^* (alpha).
    $
  ][
    Let $H'$ be a subgroup of $G'$ and let $H$ be a subgroup of $G$, in both
    cases of finite index. Suppose $phi : G' -> G$ is a homomorphism such that
    $phi(H') subset.eq H$ and $phi$ induces a one-to-one correspondence
    $G' slash H' ≅ G slash H$ of coset spaces. Let $phi'$ denote the restriction
    of $phi$ to $H'$. Then
    $
      N_(H' -> G') (phi'^* (alpha)) = phi^* (N_(H -> G) (alpha))
    $
    for $alpha in H^* (H, k)$ of even degree.
  ]
] <th:norm-properties>
_Note._ If $alpha in H^0 (H, k) = k$, $N_(H -> G) (alpha) = alpha^((G:H))$, and
so in that case we have the formula
$
  N_(H -> G) (res_(G -> H) (alpha)) = alpha^((G:H)).
$
However, _if $alpha$ has degree $> 0$, this formula is generally false_. Also,
the more general formula we might expect for
$N_(H -> G) (res_(G -> H) (alpha) beta)$ is false. (See Evens (@bib:Evens1963,
Section 6, pp.~62–3 for details.)) The corresponding formulas for corestriction
are of course true.

#corollary[
  Let $G$ be a finite group and $H$ a non-trivial subgroup. Assume $k = ZZ$ or
  $k$ is a field of characteristic $p$ where $p divides |H|$. Then
  $res_(G -> H)$ is non-trivial in infinitely many positive degrees.#idx(
    "restriction, non-triviality of",
  )#idx(
    "non-triviality of restriction",
  )
] <cor:restriction-infinite>

#proof[
  Let $p$ be a prime dividing $|H|$ and suppose $p = "char" k$ if $k$ is a
  field. Under the given hypotheses, $H$ contains a _cyclic_ subgroup of order
  $p$, and by the transitivity of restriction we may assume $H$ is that
  subgroup. Let $alpha$ generate $H^2 (H, k)$. By the double coset rule
  (Theorem~@th:norm-properties),
  $
    & res_(G -> H) (N_(H -> G) (1 + alpha)) \
    & quad quad = product_(x in D) N_(x H x^(-1) ∩ H -> H)
      (res_(x H x^(-1) -> x H x^(-1) ∩ H) x^* (1 + alpha)) \
    & quad quad = product_(x in N_G (H) slash H) (1 + x^* (alpha))
  $
  since $x H x^(-1) ∩ H = {1}$ for all $x in.not N_G (H)$. However, since $H$ is
  cyclic, for each $x in N_G (H)$, $x^* (alpha) = r alpha$ for some $r in k$,
  and it is not hard to see that $r$ is a unit in $k$ mod $|H|$. It follows that
  $exists gamma in H^(2(N_G (H):H)) (G, k)$ (some component of
  $N_(H -> G) (1 + alpha)$) such that $res(gamma) = q alpha^((N_G (H):H))$ where
  $q$ is also a unit mod $|H|$. Hence, $gamma$ and its powers all restrict
  non-trivially in $H^* (H, k)$.
]

We can now state the following elementary result---which as far as we know
cannot be proved without the above argument or its equivalent. (There are also
relatively simple topological arguments but they use substantial facts from
algebraic topology.)

#corollary[
  If $G$ is a non-trivial finite group, then $H^n (G, ZZ) != 0$ for infinitely
  many $n > 0$.#idx("non-triviality of cohomology groups") In fact, the result
  holds for each $p$-primary component $H^* (G, ZZ; p)$ for which
  $p divides |G|$.
] <cor:integral-infinite>

_Note._ One often encounters topological arguments in the literature which use
the highest _Chern class_#idx("Chern classes of a unitary representation") of a
unitary representation induced from a character $chi in Hom(H, CC^*)$ of a
subgroup. Since the highest Chern class in this case is just the norm of the
corresponding element of $H^2 (H, ZZ)$, such arguments usually mask an implicit
use of the norm. It is usually more direct just to use the norm. (See Evens
(@bib:Evens1965.))

#theorem(title: [Additivity Rules])[
  Suppose $H$ is a subgroup of $G$ of finite index, and
  $alpha, beta in H^* (H, k)$ are homogeneous elements of even degree.
  #enum(numbering: n => [(A#n)])[
    If $n = deg alpha > 0$, then
    $
      N_(H -> G) (1 + alpha) = 1 + cor_(H -> G) (alpha) + dots.c
      + N_(H -> G) (alpha)
    $
    where the intermediate terms are corestrictions with degrees between $n$ and
    $n(G : H)$.
  ][
    In general,
    $
      N_(H -> G) (alpha + beta) = N_(H -> G) (alpha) + dots.c
      + N_(H -> G) (beta)
    $
    where the intermediate terms are corestrictions from proper subgroups of
    $G$. If $H$ is normal in $G$, these subgroups contain $H$.
  ][
    Suppose $H$ is normal in $G$ of prime index $p$. Then
    $
      N_(H -> G) (alpha + beta) = N_(H -> G) (alpha)
      + cor_(H -> G) (mu) + N_(H -> G) (beta)
    $
    for some $mu in H^* (H, k)$. If $deg alpha = n < deg beta = m$, then $mu$ is
    a sum of terms of degrees strictly between $p n$ and $p m$. If $n = m$, then
    $mu$ has degree $p n$.
  ]
] <th:additivity>

== Proofs of the properties of the norm <sec:norm-proofs>

Property (N1). Let $U -> k$ be a $k H$-projective resolution, and let
$epsilon' : W' -> k$ be a $k cal(S)(K slash H)$-projective resolution. Then,
through the appropriate map $Phi' : K -> cal(S)(K slash H) wr H$, we may view
$W' ⊗ U^(⊗K slash H) -> k$ as a $k K$-projective resolution. If we do that
$N_(H -> K) (alpha)$ is represented by
$
  epsilon' ⊗ f^(⊗|K slash H|).
$
Let $epsilon'' : W'' -> k$ be a $k cal(S)(G slash K)$-projective resolution.
Then through the appropriate map $Phi'' : G -> cal(S)(G slash K) wr K$ we may
view
$
  W'' ⊗ (W' ⊗ U^(⊗K slash H))^(⊗G slash K)
  ≅ (W'' ⊗ W'^(⊗G slash K)) ⊗ U^(⊗G slash H) -> k
$
as a $k G$-projective resolution. If we do so, $N_(K -> G) (N_(H -> K) (alpha))$
is represented by
$
  epsilon'' ⊗ (epsilon' ⊗ f^(⊗|K slash H|))^(⊗|G slash K|)
  ≅ (epsilon'' ⊗ epsilon'^(⊗|G slash K|)) ⊗ f^(⊗|G slash H|).
$
On the other hand, it is not hard to see that this action of $G$ factors through
an appropriate map
$
  Phi'' : G -> (cal(S)(G slash K) wr cal(S)(K slash H)) wr H
  <= cal(S)(G slash H) wr H
$
so we can identify the cocycle on the right as representing
$
  1 wr alpha in H^* ((cal(S)(G slash K) wr cal(S)(K slash H)) wr H, k)
$
and carry it back to $G$ as called for.

Note that we have used the identification $S'' wr (S' wr H) ≅ (S'' wr S') wr H$
where $S''$ acts on $X''$, $S'$ acts on $X'$, and $H$ acts on $Y$. In that case
both sides act on $X'' times X' times Y$.

Property (N2). This follows if we can prove the formula
$
  1 wr (alpha beta) = (1 wr alpha)(1 wr beta)
$
or the corresponding formula for the external product $alpha times beta$. It is
left to the reader to verify these formulas.

Property (N3). Let $T(x)$ be a set of left coset representatives of
$H_x = K ∩ x H x^(-1)$ in $K$ so that $T = ∪_(x in D) T(x) x$ is a set of left
coset representatives of $H$ in $G$. Let
$Phi_x : K -> cal(S)(K slash H_x) wr H_x = S_x wr H_x$ be the monomial
representation given by $T(x)$. Then
$
  k t x = t' h'_(k,t) x = t' x x^(-1) h'_(k,t) x wide
  "for" k in K, t, t' in T(x), h'_(k,t) in K ∩ x H x^(-1)
$
shows that we have a commutative diagram
#norm-diagram
where $Delta$ is the $|D|$-fold diagonal homomorphism, $C$ is induced by a
product of conjugations followed by inclusions, and $B$ is an appropriate map
(discussed below). To prove (N3), choose a resolution $U -> k$ for $H$, a
resolution $W -> k$ for $cal(S)(G slash H)$, and resolutions $U(x) -> k$ and
$W(x) -> k$ for $H_x$ and $S_x$ respectively for each $x in D$. Starting with
$epsilon ⊗ f^(⊗|T|)$ on the upper right, follow it down through the diagram
putting in the appropriate resolutions at each stage and using the appropriate
maps between them.

The map $B$ is the extension to many factors of the twisting isomorphism
$(S' wr H) times (S'' wr H) ≅ (S' times S'') wr H$ which arises from the
identification $(X' times Y) ∪ (X'' times Y) = (X' ∪ X'') times Y$ for two
disjoint sets $X'$ and $X''$. ($S' times S''$ acts on $X' ∪ X''$ by letting each
factor act on its component: $(s' times s'') x = s' x$ or $s'' x$ according to
$x in X'$ or $x in X''$.)

Property (N4). This follows immediately from (N3) once it is realized that a
double coset decomposition is the same as a single coset decomposition for a
normal subgroup.

Property (N5). This follows from the fact that $1 wr alpha$ is natural with
respect to the group homomorphism $S wr H' -> S wr H$ induced by
$phi' : H' -> H$. The rigid assumptions on $G', H', G$, and $H$ are necessary so
that we can identify $G' slash H'$ with $G slash H$. We leave it to the reader
to construct the appropriate diagrams.

Properties (A1) and (A2). Since the monomial representation $Phi : G -> S wr H$
is a monomorphism, we may view $G$ as imbedded as a subgroup of $S wr H$, with
$S = cal(S)(G slash H)$. We may now use Proposition~@prop:odd-degree-sum. The
two components of
$
  1 wr (alpha + beta) = 1 wr alpha + dots.c + 1 wr beta
$
on the ends restrict to $N_(H -> G) (alpha)$ and $N_(H -> G) (beta)$
respectively. To calculate what happens to the intermediate terms under
restriction, use the double coset rule to calculate
$
  res_(S wr H -> G) ∘ cor_(S_cal(J) wr H -> S wr H).
$
This yields a sum of corestrictions from subgroups of the form
$
  G ∩ y(S_cal(J) wr H) y^(-1).
$
However, it is easy to see that for $y in S wr H$, any $y(S_cal(J) wr H) y^(-1)$
is of the form $cal(S)'_cal(J) wr H$ where $cal(S)'_cal(J)$ is the isotropy
group for some other term $T'$ in the orbit $cal(J)$. In either case, these
isotropy groups are of the form $cal(S)_r times cal(S)_s$ where
$r + s = (G : H)$. Here, $cal(S)_r$ permutes some subset of $G slash H$ of size
$r$, and $cal(S)_s$ permutes the rest. If $(cal(S)_r times cal(S)_s) wr H >= G$,
then the image $pi(G) <= cal(S)_r times cal(S)_s$, which is impossible since the
latter does not act transitively on $G slash H$. It follows that the
intermediate terms involve corestrictions from proper subgroups.

To derive the explicit formula in (A1), note that for the first intermediate
term, there is only one orbit, that of the term
$
  epsilon ⊗ (f ⊗ g ⊗ dots.c ⊗ g)
$
where $f$ represents $alpha$ and $g$ represents 1. In that case, it is not hard
to see that
$
  G ∩ S_cal(J) wr H = H.
$
Since $res_(S_cal(J) wr H -> H)$ carries the above term to $alpha$, the desired
conclusion follows.

Property (A3). This follows from the second part of
Proposition~@prop:odd-degree-sum since in that case
$(G : H) = (S wr H : H^p) = p$.

== The norm map for elementary abelian $p$-groups <sec:norm-elementary>

Let $G = P times P$ where $P$ is a cyclic group of prime order $p$.#idx(
  "elementary abelian p-groups",
  display: [elementary abelian $p$-groups],
  at: <sec:norm-elementary>,
) Since $H^n (P, ZZ) = 0$ for $n$ odd, the Künneth Formula (as in
Section~@sec:new-resolutions) tells us that
$
  H^(2n) (G, ZZ) ≅ ⨁_(i+j=n) H^(2i) (P, ZZ) ⊗ H^(2j) (P, ZZ)
$
since every $Tor$ term will involve an odd and even degree term. Moreover,
$alpha ⊗ beta$ on the right corresponds to $alpha times beta$ on the left, so
$H^(2n) (G, ZZ)$ is spanned by the products $alpha times beta$. Let $chi$
generate $H^2 (P, ZZ)$ (so $H^* (P, ZZ) = ZZ[chi | p chi = 0]$). It follows that
any element of $H^(2p) (G, ZZ)$ can be written uniquely:
$
  sum_(i+j=p) a_(i,j) chi^i times chi^j.
$
Identify $P$ with the subgroup ${1} times P$ of $P times P$.

#proposition[
  With the above notation,
  $
    N_(P -> P times P) (chi) = 1 times chi^p - chi^(p-1) times chi.
  $
] <prop:norm-elementary>

#proof[
  Write $F = P = {1} times P$, $E = P times P ≅ FF_p^2$, and
  $xi = chi times 1, eta = 1 times chi in H^2 (E, ZZ)$. As in
  Exercise~@exc:h2-hom-qz, $H^2 (E, ZZ) ≅ Hom(E, QQ slash ZZ) = hat(E)$, and
  since $E$ is elementary, the latter may be viewed as an $FF_p$-vector space
  with basis ${xi, eta}$. In what follows, we shall view $xi$ and $eta$ as
  homomorphisms $E -> QQ slash ZZ$ (with images contained in fact in
  $(1 slash p) ZZ slash ZZ ≅ FF_p$.) Then $F = Ker xi$, but we may also imbed it
  in $E$ as $F_i = Ker(eta - i xi)$ for $i = 0, dots, p-1$. (Think of $F_i$ as
  the line $eta - i xi = 0$ and $F = F_infinity$ as the line $xi = 0$.) We want
  to calculate the homogeneous polynomial of degree $p$
  $
    N_(F -> E) (chi) = sum_(j=0)^p a_j eta^j xi^(p-j).
  $
  By the double coset formula, if we restrict $N_(F -> E) (chi)$ to $F_i$, we
  obtain zero. (For $E = F F_i$ consists of _one_ double coset and
  $F ∩ F_i = {0}$.) However, we saw in Section~@sec:abelian-rings that the
  subring $S_ZZ (hat(E))$ generated by elements of degree 2 is in positive
  degrees just the symmetric algebra#idx("symmetric algebra") over $FF_p$ of the
  $FF_p$-vector space $hat(E)$. Also, on this subring of $H^* (E, ZZ)$,
  restriction to $F_i$ is induced by the map of dual spaces
  $hat(E) -> hat(F)_i$. By calculating with symmetric algebras, it is not hard
  to see that $Ker res_(E -> F_i) ∩ S_ZZ (hat(E))$ is the principal ideal
  generated by $eta - i xi$. It follows that $N_(F -> E) (chi)$ is divisible in
  $S_ZZ (hat(E))$ by $eta - i xi$ for each $i$. Hence, it is divisible by their
  product, which is
  $
    product_(i=0)^(p-1) (eta - i xi) = eta^p - xi^(p-1) eta,
  $
  so $N_(F -> E) (chi) = c(eta^p - xi^(p-1) eta)$ for some integer $c$. On the
  other hand, by the double coset formula for $res_(E -> F) ∘ N_(F -> E)$,
  restricting to $F$ (where $eta |-> chi, xi |-> 0$) sends $N_(F -> E) (chi)$ to
  $chi^p$ so $c equiv 1 mod p$.
]

We will need the following result in order to prove an important theorem of
Serre.

#corollary[
  Let $E$ be an elementary abelian $p$-group#idx(
    "elementary abelian p-group",
    display: [elementary abelian $p$-group],
  ) and let $F$ be a subgroup. Then for each $chi in H^2 (F, ZZ)$ we have
  $
    N_(F -> E) (chi) = product_(res_(E -> F) (eta) = chi) eta.
  $
] <cor:norm-product>

#proof[
  Suppose $E >= E' >= F$, and suppose the corollary has been established for the
  intermediate stages. Then
  $
    N_(F -> E) (chi) = N_(E' -> E) (N_(F -> E') (chi))
    & = N_(E' -> E) (product_(eta' |-> chi) eta')
    = product_(eta' |-> chi) N_(E' -> E) (eta') \
    & = product_(eta' |-> chi) (product_(eta |-> eta') eta)
    = product_(eta |-> chi) eta.
  $
  It follows that it suffices to prove the Corollary for $(E : F) = p$.

  If $chi = 0$, then $N(chi) = 0$, so we may assume $chi != 0$. Identify $chi$
  with an element of $Hom(F, QQ slash ZZ) = H^2 (F, ZZ)$ as above. Since $F$ is
  elementary abelian, it follows that the image of $chi$ has order $p$ and
  $F_1 = Ker chi$ is of index $p$. Also, $chi = inf_(F slash F_1 -> F) chi_1$
  for an appropriate $chi_1 in H^2 (F slash F_1, ZZ)$. Since
  $(E : F) = (E slash F_1 : F slash F_1) = p$, we have by
  Theorem~@th:norm-properties(N5)
  $
    N_(F -> E) (chi) & = N_(F -> E) (inf_(F slash F_1 -> F) chi_1) \
                     & = inf_(E slash F_1 -> E)
                       (N_(F slash F_1 -> E slash F_1) chi_1).
  $
  Also, there are exactly $p = (E : F)$ elements $eta in H^2 (E, ZZ)$ such that
  $res_(E -> F) eta = chi = inf_(F slash F_1 -> F) (chi_1)$, and since there are
  $p$ elements of the form $inf_(E slash F_1 -> E) (eta_1)$, where
  $res_(E slash F_1 -> F slash F_1) (eta_1) = chi_1$, these are all the elements
  entering into the desired product. This reduces us to the case
  $E slash F_1 > F slash F_1$, i.e., it suffices to prove the corollary for
  $|E| = p^2$ and $|F| = p$. However, this is the case just considered in
  Proposition~@prop:norm-elementary where we obtained
  $
    eta^p - xi^(p-1) eta = product_(i=0)^(p-1) (eta - i xi),
  $
  and the elements $eta - i xi$ are the $p$ elements of $H^2 (E, ZZ)$ which
  restrict to $chi$.
]

#proposition[
  Let $G$ be a group and $P$ a cyclic group of prime order $p$ and $k$ a field
  of characteristic $p$. Identify $G$ with the subgroup $1 times G$ of
  $P times G$. The map
  $N_(G -> P times G) : H^(e v) (G, k) -> H^(e v) (P times G, k)$ is a ring
  homomorphism. (For $p = 2$, it is not necessary to restrict to even degrees.)
] <prop:norm-ring>

#proof[
  The norm is always multiplicative. In this case, it is also additive. For we
  have
  $
    N(alpha + beta) = N(alpha) + cor(mu) + N(beta)
  $
  by Theorem~@th:additivity(A3). The result follows from the next lemma.
]

#lemma[
  For $k$ a field of characteristic $p > 0$,
  $cor : H^* (G, k) -> H^* (P times G, k)$ vanishes.
] <lem:cor-vanishes>

#proof[
  We have $cor ∘ res = p Id = 0$. However, since $P$ is a direct factor of
  $P times G$, it follows that $res$ is onto $H^* (G, k)$. Indeed, let
  $iota : G -> P times G$ denote the map identifying $G$ with $1 times G$, and
  choose a splitting $pi : P times G -> G$ such that $pi ∘ iota = Id$. Then, by
  functoriality, $res ∘ pi^* = iota^* ∘ pi^* = Id$.
]

#corollary[
  Let $E$ be an elementary abelian $p$-group, $F$ a subgroup, and $k$ a field of
  characteristic $p$. Then $N_(F -> E) : H^(e v) (F, k) -> H^(e v) (E, k)$ is a
  ring homomorphism. (For $p = 2$, it is not necessary to restrict to even
  degrees.)
] <cor:norm-ring>

#proof[
  Use the transitivity of the norm.
]

Note that $N_(F -> E)$ is an $FF_p$-algebra homomorphism, but is not in general
a $k$-algebra homomorphism since, for $a in k$, we have
$N_(F -> E) (a alpha) = a^((E:F)) N_(F -> E) (alpha)$.

== Serre's theorem <sec:serre>

Let $G$ be a finite $p$-group.#idx("Serre’s Theorem", at: <sec:serre>) As in
Section~@sec:bocksteins and Exercise~@exc:h2-hom-qz, we may identify
$
  H^2 (G, ZZ) ≅ Hom(G, QQ slash ZZ),
$
so we may think of the non-trivial elements of order $p$ in $H^2 (G, ZZ)$ as
homomorphisms $beta : G -> QQ slash ZZ$ with image
$(1 slash p) ZZ slash ZZ ≅ ZZ slash p ZZ$. These are exactly the $beta$ with
$H = Ker beta$ a maximal normal subgroup of $G$ of index $p$. In fact, the basic
theory of $p$-groups (Hall @bib:Hall1959, Theorem 4.3.2) tells us that the
following conditions are equivalent for a $p$-group: (i) $H$ is maximal normal;
(ii) $H$ is maximal; (iii) $H$ is of index $p$. It follows that any maximal
subgroup $H$ of a $p$-group $G$ is the kernel of a $beta$ of order $p$.
Moreover, two such $beta$'s with the same kernel differ by multiplication by an
integer $r$ where $(r, p) = 1$. We shall abuse notation slightly by writing
$beta_H$ for any $beta$ with $Ker beta = H$. Let $G_2$ denote the Frattini
subgroup of $G$, i.e., the intersection of all maximal subgroups of $G$ (Hall
@bib:Hall1959, Section 10.4). Since there is a homomorphism from $G$ to some
$(ZZ slash p ZZ)^d$ with kernel $G_2$, it follows that $G slash G_2$ is
elementary abelian. Similarly, it is not hard to see that if $G slash H$ is
elementary abelian, then $H >= G_2$. (You can always find a collection of
$beta$'s of order $p$ whose kernels intersect in $H$.) It follows easily from
the above facts that
$
  inf : H^2 (G slash G_2, ZZ) = Hom(G slash G_2, QQ slash ZZ)
  -> H^2 (G, ZZ) = Hom(G, QQ slash ZZ)
$
is a monomorphism onto the subgroup of all $beta$ with $p beta = 0$.

There is another useful description of the Frattini subgroup. Since
$G slash G_2$ is abelian, $G_2 >= [G, G]$, the subgroup of $G$ generated by
commutators. Since $G slash G_2$ has exponent $p$, it follows that $G_2 >= G^p$,
the subgroup of $G$ generated by $p$th powers. On the other hand, it is clear
that $G slash [G, G] G^p$ is elementary abelian so by the above reasoning
$[G, G] G^p >= G_2$. Hence, $G_2 = [G, G] G^p$.

#theorem(title: [Serre])[
  Let $G$ be a finite $p$-group. $G$ is not elementary abelian if and only if
  there exist maximal subgroups $H_1, H_2, dots, H_k$ such that
  $
    beta_(H_1) beta_(H_2) dots beta_(H_k) = 0
  $
  in $H^* (G, ZZ)$.
] <th:serre>

#proof[
  If $G$ is elementary abelian, then by the results in
  Section~@sec:abelian-rings the subring of $H^* (G, ZZ)$ generated by
  $H^2 (G, ZZ) ≅ hat(G)$ is in positive degrees a symmetric algebra over $FF_p$.
  Hence, no product of non-trivial elements in $H^2 (G, ZZ)$ can vanish.

  Conversely, suppose $G$ is not elementary abelian, i.e., $G_2 != {1}$. Let
  $G_3 = [G, G_2] G_2^p$. $G_2 slash G_3$ is elementary abelian and central in
  $G slash G_3$ by definition. It is also non-trivial. For, in general, if $G$
  is a $p$-group, and $N$ is a non-trivial normal subgroup, then
  $N slash [G, N]$ is non-trivial (Huppert @bib:Huppert1967, Chapter III,
  Theorem 2.6), so its maximal elementary abelian factor group
  $N slash N^p [G, N]$ is also non-trivial. Hence, we may choose a subgroup
  $M >= G_3$ which is of index $p$ in $G_2$ and normal in $G$. Thus,
  $
    ZZ slash p ZZ ≅ G_2 slash M -> G slash M -> G slash G_2
  $
  is a central extension with kernel cyclic of order $p$, and _it does not
  split_ since $G slash M$ is not elementary abelian. We claim that it is enough
  to prove the theorem for $G slash M$, i.e., we may assume $G_2$ is cyclic of
  order $p$. For,
  $
    inf : H^2 (G slash M, ZZ) = Hom(G slash M, QQ slash ZZ)
    -> H^2 (G, ZZ) = Hom(G, QQ slash ZZ)
  $
  is a monomorphism, so if there are non-trivial elements
  $overline(beta)_i in H^2 (G slash M, ZZ)$ of order $p$ with product zero in
  $H^* (G slash M, ZZ)$, their inflations $beta_i in H^2 (G, ZZ)$ are
  non-trivial and have product 0.

  Assume now that $G_2$ is cyclic of order $p$. We shall show that $G$ contains
  a subgroup $K$ which is not elementary abelian, with $K_2 = G_2$, and for
  which the theorem is true. This suffices by the following argument. Choose
  non-trivial elements $beta_1, dots, beta_r$ of order $p$ in $H^2 (K, ZZ)$ with
  product 0. Since $K_2 = G_2$, we have $beta_i = inf(overline(beta)_i)$ for
  some $overline(beta)_i in H^2 (K slash G_2, ZZ)$. Write
  $overline(G) = G slash G_2$ and $overline(K) = K slash G_2$. Since
  $(G : K) = (overline(G) : overline(K))$, it follows from
  Theorem~@th:norm-properties (N2), (N5) that
  $
    0 = N_(K -> G) (0) & = N_(K -> G) (inline(product) beta_i) \
                       & = N_(K -> G) (inf(inline(product) overline(beta)_i)) \
                       & = inf(
                           N_(overline(K) -> overline(G))
                           (inline(product) overline(beta)_i)
                         ) \
                       & = inf(
                           inline(product)
                           N_(overline(K) -> overline(G)) (overline(beta)_i)
                         ).
  $
  However, by Corollary~@cor:norm-product,
  $N_(overline(K) -> overline(G)) (overline(beta)_i)$ is a product of
  non-trivial elements of $H^2 (G slash G_2, ZZ)$ (necessarily of order $p$).
  Substituting in the above equation and inflating to $G$, we have the desired
  result.

  We now show the existence of the desired subgroup $K$. If $G$ contains a
  cyclic subgroup $K$ of order $p^2$, we are done. For, in that case,
  ${1} < K_2 = K^p <= G^p <= G_2 ≅ ZZ slash p ZZ$ and so $K_2 = G_2$. Also,
  $H^2 (K, ZZ) = Hom(K, QQ slash ZZ)$ is generated by an element $chi$ of order
  $p^2$, so $beta = p chi$ is of order $p$ and satisfies
  $beta^2 = p^2 chi^2 = 0$.

  Hence, we may assume that every non-trivial element of $G$ has order $p$, and,
  since $G$ is not cyclic or elementary abelian, that $G slash G_2$ has rank at
  least 2. Consider subgroups $G >= K > G_2$ such that
  $overline(K) = K slash G_2$ has rank 2. At least one such $K$ is not abelian
  or it would follow that every pair of elements of $G$ commutes, and, since
  every element has order $p$, $G$ would be elementary abelian. Then, at least
  one commutator $[x, y] != 1$ with $x, y in K$, and it follows easily that
  $K_2 = G_2$. We shall verify the theorem for such $K$.

  Let $H > K_2$ be a maximal subgroup of $K$. $H$ is necessarily abelian (since
  it is of order $p^2$), and it is not cyclic, so $H$ is elementary abelian of
  rank 2. Let $H^2 (H, ZZ) = ZZ eta ⊕ ZZ zeta$. Let $x H$ generate the cyclic
  group $K slash H$. We may suppose that conjugation by $x$ is a non-trivial
  automorphism of $H$ or else $K$ would be abelian. By standard linear algebra,
  we know that, up to a change of basis in $H$, there is only one way an element
  of order $p$ can act non-trivially on $hat(H) = H^2 (H, ZZ)$, so we may
  suppose
  $
     x^* (eta) & = eta \
    x^* (zeta) & = eta + zeta.
  $
  Note that if $y K_2$ generates $H slash K_2$, we must have $x^(-1) y x = y z$
  where $z$ generates $K_2$. (Otherwise, it would follow that $x$ acts trivially
  on $H$.) Hence,
  $
    eta(z) = eta(x^(-1) y x y^(-1)) = x^* (eta)(y) - eta(y) = 0
  $
  so $eta(G_2) = 0$, and $eta = inf overline(eta)$ where $overline(eta)$
  generates $H^2 (H slash G_2, ZZ)$. It follows as above that $N_(H -> K) (eta)$
  is a product of inflations of non-trivial elements of $H^2 (K slash K_2, ZZ)$,
  i.e., it is a product of non-trivial elements of $H^2 (K, ZZ)$ of order $p$.

  Choose $alpha in H^2 (K, ZZ)$ with kernel $H$. To complete the proof, it
  suffices to show that
  $
    alpha N_(H -> K) (eta) = 0.
  $
  To see this, argue as follows. Since $x$ acts trivially on $H^* (K, ZZ)$, we
  have
  $
    N(zeta) = x^* N(zeta) = N(x^* zeta) & = N(eta + zeta) \
                                        & = N(eta) + cor mu + N(zeta)
  $
  where $mu in H^* (H, ZZ)$. It follows that $N(eta) = - cor mu$ so
  $
    alpha N(eta) = - alpha cor(mu) = - cor(res(alpha) mu) = - cor(0 mu) = 0.
  $
]

The above proof relies in part on work of Okuyama and Sasaki (@bib:Okuyama1990).
The argument clearly depends on some understanding of the integral cohomology
rings of non-elementary abelian groups of order $p^3$. For $p = 2$, such a group
is either $ZZ slash 8 ZZ$, $ZZ slash 2 ZZ times ZZ slash 4 ZZ$, or the dihedral
or quaternion group of order 8. These cohomology rings are known. (See Cartan
and Eilenberg (@bib:Cartan1956, Section XII.7) for quaternion groups and Evens
(@bib:Evens1965, Section 5) for the dihedral group.) In each such case there is
a cyclic normal subgroup of order 4 which in the above argument is the simpler
case. For $p$ odd, one of the non-elementary abelian groups of order $p^3$ has
exponent $p$, and it is basically for that case that we need the last argument.
(See Lewis#idx("Lewis") (@bib:Lewis1968) for a complete description of the
integral cohomology ring of that group.)

Serre originally stated the theorem as follows.

#corollary(title: [Serre])[
  Let $G$ be a projective limit of finite $p$-groups. $G$ is not elementary
  abelian if and only if there exist non-trivial elements
  $alpha_1, alpha_2, dots, alpha_r in H^1 (G, FF_p) = Hom(G, FF_p)$ such that
  for $p = 2$
  $
    alpha_1 alpha_2 dots alpha_r = 0
  $
  or for $p$ odd the product of the Bocksteins
  $
    delta alpha_1 delta alpha_2 dots delta alpha_r = 0.
  $
] <cor:serre>

#proof(title: [Outline of a Proof.])[
  The reduction from projective limits of $p$-groups to $p$-groups poses no
  difficulties. Also, one can derive the original form from the version above
  without too much difficulty. In particular, the elements of order $p$ in
  $H^2 (G, ZZ)$ may be viewed as integral Bocksteins of elements
  $alpha in H^1 (G, FF_p)$ and their reductions modulo $p$ are the Bocksteins
  $delta alpha$. The form of the theorem for $p = 2$ follows if one realizes
  that in that case $delta alpha = alpha^2$ for $alpha in H^1 (G, FF_2)$.
  Alternately, one may just reprove the theorem as above for $p = 2$ taking
  coefficients in $FF_2$ and realizing that everything commutes so the norm
  arguments may be used directly for elements of degree 1.
]

Serre's (@bib:Serre1965a) proof used an elegant geometric argument in which the
polynomial subring of $H^* (G slash G_2, FF_p)$ generated by
$delta H^1 (G slash G_2, FF_p)$ is considered as the coordinate ring of affine
$n$-space. He took as his starting point a relation among the polynomial
generators derived using Steenrod operations. Serre (@bib:Serre1987) later
presented an independent proof which does not use algebraic geometry. The
theorem has also been proved by Kroll (@bib:Kroll1985).

All the more recent proofs of Serre's Theorem allow one to determine an upper
bound for the minimum number of terms in a vanishing product. We leave it to the
reader to determine the number implicit in our proof.

#exercise[
  Carefully analyse the proof of Theorem~@th:serre to find an upper bound for
  the degree in which the relation occurs. Distinguish the case $p = 2$ and the
  case $p$ is odd.
] <exc:serre-bound>
