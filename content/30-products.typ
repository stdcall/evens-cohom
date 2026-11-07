#import "main-defs.typ": Ext, FF, Hom, Id, Im, QQ, Tor, ZZ, idx, sidx
#import "statements.typ": (
  exercise, multline, proof, proposition, unnumbered-example,
)
#import "diagrams/30-products.typ": (
  cross-interchange, cross-naturality, diagonal-square, projection-square,
)
#import "diagrams/30-connecting.typ": connecting-triangle, exact-ladder
#import "diagrams/30-witt.typ": witt-ladder

= Products in cohomology <ch:products>

$H^* (G, k)$ may be endowed with a multiplicative structure which turns it into
a commutative graded ring#idx("commutative graded ring"). (Here, 'commutative
graded' means that the product satisfies the graded commutation rule
$alpha beta = (-1)^(p q) beta alpha$ for $alpha in H^p (G, k)$,
$beta in H^q (G, k)$.) Much of this monograph will be concerned with what is
known about the structure of this ring and how it is related to the structure of
$G$. At present, unfortunately, there is relatively little such knowledge.

The product---often called the _cup_ product---was originally defined by means
of the bar resolution by defining a product $f g$ in $C^* (G, k)$ which made it
a _differential graded algebra_#idx("differential graded algebra"). That means
that the coboundary morphism $d : C^* (G, k) -> C^* (G, k)$ is a
_derivation_#idx("derivation of an algebra"), i.e. it satisfies
$
  d(f g) = (d f) g + (-1)^p f d g wide "for" f in C^p (G, k), g in C^q (G, k).
$
The product in this algebra is not exactly commutative but only commutative (in
the graded sense) modulo coboundaries.

For our purposes, it will be important to introduce the product structure in a
somewhat more general context. First, we need products for coefficient modules
other than the ring $k$, and we also want to be able to compute products at the
cochain level for resolutions other than the bar resolution.

== Definitions <sec:products-definitions>

Given $G$-modules $A$ and $B$, the _cup product_#idx("cup product") will be a
collection of homomorphisms
$
  H^r (G, A) ⊗ H^s (G, B) -> H^(r+s) (G, A ⊗ B).
$
(In general, we shall also use the term 'pairing'#idx("pairing") for a
homomorphism of a tensor product into a third group.) If in addition we are
given a $G$-homomorphism ($G$-pairing) $A ⊗ B -> C$, we may compose to produce a
collection of pairings
$
  H^r (G, A) ⊗ H^s (G, B) -> H^(r+s) (G, C)
$
called the _cup product_ relative to $A ⊗ B -> C$. In particular, if $A = B = C$
is a ring and the multiplication map $A ⊗ A -> A$ is a $k G$-morphism, then the
cup product makes $H^* (G, A)$ into a graded ring. More generally, if $A$ is a
$k G$-ring as above and $M$ is both a $G$-module and an $A$-module such that the
action $A ⊗ M -> M$ is a $G$-morphism, then $H^* (G, M)$ is a graded module over
$H^* (G, A)$. The most interesting case is, as mentioned above, $A = k$ with $G$
acting trivially.

The cup product is defined in two stages. First, let $G$ and $H$ be groups, and
let $A$ be a $k G$-module and $B$ a $k H$-module. Let $X -> k$ be a
$k G$-projective resolution and $Y -> k$ a $k H$-projective resolution. Define
the _cross_ product#idx("cross product")
$
  Hom_G (X, A) ⊗ Hom_H (Y, B) arrow.r^times Hom_(G times H) (X ⊗ Y, A ⊗ B)
$
by
$
  (f times g)(x ⊗ y) = f(x) ⊗ g(y)
$
for $f in Hom_G (X, A)$, $g in Hom_H (Y, B)$. This induces a map on the
cohomology of these complexes which, when composed with the Künneth map#idx(
  "Künneth Theorem",
), induces a homomorphism
$
  H^* (G, A) ⊗ H^* (H, B) -> H^* (G times H, A ⊗ B)
$
which preserves (total) degree. If $alpha in H^r (G, A), beta in H^s (H, B)$ we
denote the image of $alpha ⊗ beta$ in $H^(r+s) (G times H, A ⊗ B)$ by
$alpha times beta$#idx(
  "alpha x beta",
  display: [$alpha times beta$],
  sort: "alpha x beta",
)#sidx($alpha times beta$, "alpha x beta", sort: "041")#idx(
  "x: cross product",
  display: [$times$: cross product],
  sort: "times: cross product",
)#sidx($times$, "x", desc: [cross product], sort: "050").

Suppose that $G$ is a group and $A$ and $B$ are $k G$-modules. Let
$Delta : G -> G times G$ denote the diagonal homomorphism#idx(
  "diagonal homomorphism",
) defined by $Delta(x) = x times x$, and let $G$ act on $A ⊗ B$ through $Delta$.
Then by functoriality there is an induced homomorphism
$
  Delta^* : H^* (G times G, A ⊗ B) -> H^* (G, A ⊗ B).
$
(Remember that cohomology is contravariant in $G$.) Define the cup product#idx(
  "cup product",
) as the composition of $Delta^*$ with the cross product. Thus for
$alpha in H^r (G, A)$ and $beta in H^s (G, B)$,
$alpha beta in H^(r+s) (G, A ⊗ B)$ is given by
$
  alpha beta = Delta^* (alpha times beta).
$
The cup product is often denoted $alpha union beta$, but it is simpler to denote
it by ordinary product notation.

In order to derive the formal properties of the cup product, we must state the
corresponding formal properties for the cross product. The proofs are perfectly
clear from the definitions, and the reader is advised to work some of them out.

+ Let $phi : G' -> G$ be a group homomorphism. If $A$ is a $G$-module and $A'$
  is a $G'$-module, then $A$ may be viewed as a $G'$-module through $phi$.
  Suppose $f : A -> A'$ is a $G'$-module homomorphism, i.e.
  $f(phi(x') a) = x' f(a)$ for $x' in G'$ and $a in A$. Then there is an induced
  homomorphism
  $
    f^* phi^* = (phi, f)^* : H^* (G, A) -> H^* (G', A').
  $
  Suppose similarly that there is such a pair $psi : H' -> H$, $g : B -> B'$.
  Then there is a commutative diagram
  #cross-naturality

+ If we have three groups $G, H$, and $K$ and corresponding modules $A, B$, and
  $C$, then, assuming we identify
  $
    (A ⊗ B) ⊗ C = A ⊗ (B ⊗ C) = A ⊗ B ⊗ C,
  $
  we have#idx("cross product, associativity of")
  $
    (alpha times beta) times gamma = alpha times (beta times gamma).
  $

+ If $1$ denotes the trivial group, then $H^* (1, k) = H^0 (1, k) = k$, and we
  may identify $k ⊗ A = A$. Then for $1 in k, alpha in H^* (G, A)$ we have
  $1 times alpha = alpha$. With similar conventions, $alpha times 1 = alpha$.

+ Let $A$ be a $G$-module and $B$ an $H$-module. Let
  $tau : H times G -> G times H$ and $t : A ⊗ B -> B ⊗ A$ be the morphisms which
  interchange factors. Then for $alpha in H^r (G, A)$ and $beta in H^s (H, B)$,
  we have#idx("cross product, commutativity of")
  $
    (tau, t)^* (alpha times beta) = (-1)^(r s) beta times alpha.
  $
  Another way to say this is that the diagram
  #cross-interchange
  commutes where the map $T$ on the left interchanges factors and multiplies by
  the sign $(-1)^(r s)$. (That is what we would expect from the sign convention
  for graded objects.) Note that $T$ is induced by the interchange map for
  complexes $X ⊗ Y -> Y ⊗ X$. The sign must be included for $T$ to commute with
  the differentials.

The corresponding facts for the cup product follow readily.

+ Let $phi : G' -> G$ be a homomorphism of groups and suppose $f : A -> A'$ and
  $g : B -> B'$ are consistent module homomorphisms as above. Then
  $(phi, f ⊗ g)^* (alpha beta) = (phi, f)^* (alpha) (phi, g)^* (beta)$. This
  follows easily using the commutative diagram of group homomorphisms
  #diagonal-square

+ Let $A, B$, and $C$ be $G$-modules. Then for $alpha in H^* (G, A)$,
  $beta in H^* (G, B)$, and $gamma in H^* (G, C)$, we have
  $(alpha beta) gamma = alpha (beta gamma)$#idx(
    "cup product, associativity of",
  ).

+ Let $1$ be the identity element of $k = H^0 (G, k)$. Then if we identify
  $k ⊗ A = A$ and $A ⊗ k = A$, we have $1 alpha = alpha 1 = alpha$ for
  $alpha in H^* (G, A)$. To prove this use the assertions (a) and (c) above for
  the cross product and the fact that if $pi : G -> 1$ is the trivial group
  homomorphism then we have a commutative diagram
  #projection-square
  Also use the fact that $pi^* (1) = 1 in H^0 (G, k)$.

+ Let $A$ and $B$ be $G$-modules, and let $t : A ⊗ B -> B ⊗ A$ interchange
  factors. ($t$ is a $G$-morphism.) Then for $alpha in H^r (G, A)$,
  $beta in H^s (G, B)$,#idx("cup product, commutativity of")
  $
    t^* (alpha beta) = (-1)^(r s) beta alpha.
  $
  To prove this it suffices to note that $tau Delta = Delta$.

If $A$ is a $k G$-ring, then we may conclude from the above statements that
$H^* (G, A)$ is an associative graded ring with identity $1 in H^0 (G, A) = A^G$
(the image of $1 in k$). Moreover, if $M$ is an $A$-module which is also a
$k G$-module with consistent action, then we may conclude that $H^* (G, M)$ is a
graded $H^* (G, A)$-module---with $1$ acting as the identity. Finally, if $A$ is
a commutative $k G$-ring, it follows that $H^* (G, A)$ is a _commutative graded
ring_#idx("commutative graded ring"), i.e. $beta alpha = (-1)^(r s) alpha beta$
for $alpha$ homogeneous of degree $r$ and $beta$ homogeneous of degree $s$. Note
also that by functoriality (property (a)), induced maps in cohomology are ring
homomorphisms (or module homomorphisms in the module case).

== Computations <sec:products-computations>

It is often useful to describe the cup product explicitly at the level of
cochains. For this purpose we need an explicit description of the map
$Delta^* : H^* (G times G, A ⊗ B) -> H^* (G, A ⊗ B)$.

Let $X -> k$ be a projective $G$-resolution. Then on the left we would be using
the $G times G$-projective resolution $X ⊗ X -> k$. Hence, to describe the map
$Delta^*$ we need a map of _complexes_ $D : X -> X ⊗ X$ which is consistent with
augmentations and the homomorphism $Delta : G -> G times G$, i.e.
$D(g x) = Delta(g) D(x)$. Such a map is unique up to chain homotopy. We give
examples of such _diagonal_ maps#idx("diagonal chain map") $D$ for interesting
complexes.

_The bar resolution_: Let $B -> k$ be the bar resolution as defined earlier.
Then it is not hard to check that the following map---called the
Alexander–Whitney map#idx("Alexander–Whitney map")---is an appropriate diagonal
map:
$
  D[x_1|x_2|...|x_n] = sum_(r=0)^n [x_1|...|x_r] ⊗ (x_1...x_r)[x_(r+1)|...|x_n].
$
If $f in C^r (G, A)$ and $g in C^s (G, B)$ are cochains for the bar resolution,
then at this level the cup product is given by
$
  (f union g)(x_1|x_2|...|x_(r+s))
  = f(x_1|...|x_r) ⊗ (x_1...x_r) g(x_(r+1)|...|x_(r+s)).
$
At the cochain level using the bar resolution, the cup product is associative
with identity, but the commutativity formulas mentioned above only hold up to
cochain homotopy.

_The special resolution for cyclic groups_: Let $G = ⟨g | g^m = 1⟩$ and let
$X_n = k G x_n, epsilon(x_0) = 1, d_n (x_n) = (g - 1) x_(n-1)$ for $n$ odd and
$d_n (x_n) = T x_(n-1)$ for $n$ even, $n > 0$. Then the following map is a
diagonal map (see Cartan and Eilenberg @bib:Cartan1956, Section XII.7):

$D = sum D_(r,s)$ where $D_(r,s) : X_(r+s) -> X_r ⊗ X_s$, and
$
  D_(r,s) (x_(r+s)) & = x_r ⊗ x_s wide r "even" \
  D_(r,s) (x_(r+s)) & = x_r ⊗ g x_s wide r "odd," s "even" \
  D_(r,s) (x_(r+s)) & = sum_(0 <= i < j < m) g^i x_r ⊗ g^j x_s wide r, s "odd."
$
A tedious but fairly routine calculation shows that this map commutes with the
relevant differentials in $X$ and $X ⊗ X$. Using this diagonal, we may calculate
products for a cyclic group#idx("cyclic group, products for") $G$. Thus if $A$
and $B$ are $G$-modules and $a in A$ and $b in B$ represent cohomology classes
in degrees $r$ and $s$ respectively, the cup product of these classes is
represented by
$
                               a ⊗ b & wide r "or" s "even" \
  sum_(0 <= i < j < m) g^i a ⊗ g^j b & wide r, s "odd."
$
(We use here that $g b = b$ if $b in B^G$ represents a cohomology class of
_even_ degree.) In particular, if $A$ is a ring on which $G$ acts trivially, it
follows that the ring structure is given by
$
               a b & wide r "or" s "even" \
  (m(m - 1))/2 a b & wide r, s "odd."
$

Let $k$ be a field of characteristic $p$ dividing $|G|$ and suppose $p^c$ is the
exact power of $p$ dividing $|G|$. Then it follows that#idx(
  "cyclic group, cohomology ring of",
)
$
  H^* (G, k) = k[eta, xi | deg eta = 1, deg xi = 2, eta^2 = 0]
$
if $p$ is odd or if $p = 2$ and $c > 1$, and
$
  H^* (G, k) = k[eta | deg eta = 1]
$
if $p = 2$ and $c = 1$. Also, if $M$ is any $k G$-module, then multiplication by
$xi$ is an isomorphism $H^q (G, M) -> H^(q+2) (G, M)$ for $q > 0$ in general,
and multiplication by $eta$ is an isomorphism $H^q (G, M) -> H^(q+1) (G, M)$ for
$q > 0$ if $p = 2$ and $c = 1$. We only obtain an epimorphism in general for
$q = 0$.

Note that $H^1 (G, k) = Hom_(ZZ) (G, k)$ since $G$ acts trivially on $k$, and
$eta$ may be chosen to be the homomorphism characterized by $eta(g) = 1$.

== Connecting homomorphisms and Bocksteins <sec:bocksteins>

Let $G$ be a group and let $0 -> A' -> A -> A'' -> 0$ be a short exact sequence
of $k G$-modules. Then we know from homological algebra that there is a natural
_connecting homomorphism_#idx("connecting homomorphism")
$delta : H^* (G, A'') -> H^* (G, A')$ which raises degree by 1 and such that the
sequence
$
  dots.c -> H^n (G, A') -> H^n (G, A) -> H^n (G, A'') arrow.r^delta
  H^(n+1) (G, A') -> ...
$
is exact. Suppose that $G$ and $H$ are groups, $A$ is a $k G$-module, and
$0 -> B' -> B -> B'' -> 0$ is an exact sequence of $k H$-modules. Let
$C = Im{A ⊗ B' -> A ⊗ B}$ and let $j : A ⊗ B' -> C$ be the accompanying
epimorphism. Then $0 -> C -> A ⊗ B -> A ⊗ B'' -> 0$ is an exact sequence of
$G times H$-modules.

#proposition[
  With the notation as above, if $alpha in H^r (G, A)$ and
  $beta'' in H^s (H, B'')$, then
  $
    delta(alpha times beta'') = (-1)^r j^* (alpha times delta(beta'')).
  $
  With suitable reversal of roles for $G$ and $H$, and with a short exact
  sequence of $k G$-modules,
  $
    delta(alpha'' times beta) = j^* (delta(alpha'') times beta).
  $
] <prop:connecting-cross>

#proof[
  Let $X -> k$ be a $G$-projective resolution and $Y -> k$ an $H$-projective
  resolution. Then, since $X ⊗ Y$ is $k(G times H)$-projective,
  #multline(
    $0 -> Hom_(G times H) (X ⊗ Y, C) -> Hom_(G times H) (X ⊗ Y, A ⊗ B)$,
    $-> Hom_(G times H) (X ⊗ Y, A ⊗ B'') -> 0$,
  )
  is exact. Let $f in Hom_G (X, A)$ be a _cocycle_ representing $alpha$ and let
  $g'' in Hom_H (Y, B'')$ be a _cocycle_ representing $beta''$. Choose
  $g in Hom_H (Y, B)$ mapping onto $g''$; then by naturality $f times g$ maps
  onto $f times g''$. Because the map $times$ is a map of complexes, the rule
  for the differential in a tensor product yields
  $
    d(f times g) = d f times g + (-1)^r f times d g = (-1)^r f times d g.
  $
  Since $d g'' = 0$, it follows from the exactness of
  $
    0 -> Hom_H (Y, B') -> Hom_H (Y, B) -> Hom_H (Y, B'') -> 0
  $
  that $d g$ is the image of a $g' in Hom_H (Y, B')$ which represents
  $delta beta''$. Hence, $(-1)^r f times g' in Hom_(G times H) (X ⊗ Y, A ⊗ B')$
  maps onto $d(f times g)$. From the commutativity of
  #connecting-triangle
  it follows that $j^* ((-1)^r f times g')$ represents
  $delta(alpha times beta'')$.
]

#proposition[
  Let $G$ be a group, let
  $
    0 -> A' -> A -> A'' -> 0 \
    0 -> C' -> C -> C'' -> 0
  $
  be short exact sequences of $G$-modules, and let $B$ be a $G$-module. Suppose
  there is a commutative diagram
  #exact-ladder
  Then, using the cup products induced by the vertical maps, we have
  $
    delta(alpha'' beta) = delta(alpha'') beta
  $
  for $alpha'' in H^r (G, A'')$ and $beta in H^s (G, B)$. Similarly, replacing
  the sequence of $A$'s by a single module and $B$ by a sequence, and supposing
  the appropriate diagram, we have
  $
    delta(alpha beta'') = (-1)^r alpha delta(beta'').
  $
] <prop:connecting-cup>

The most important connecting homomorphisms are those arising from the two exact
sequences
$
  0 -> ZZ arrow.r^p ZZ -> ZZ slash p ZZ -> 0
$
and
$
  0 -> ZZ slash p ZZ -> ZZ slash p^2 ZZ -> ZZ slash p ZZ -> 0
$
where $p$ is a prime. We shall ordinarily denote the first one#idx(
  "beta: Bockstein",
  display: [$beta$: Bockstein],
  sort: "beta: bockstein",
)#sidx(
  $beta$,
  "beta",
  desc: [Bockstein],
  sort: "042",
)
$
  beta : H^n (G, ZZ slash p ZZ) -> H^(n+1) (G, ZZ)
$
and the second one#idx(
  "delta: Bockstein",
  display: [$delta$: Bockstein],
  sort: "delta: bockstein",
)#sidx($delta$, "delta", desc: [Bockstein], sort: "044")
$
  delta : H^n (G, ZZ slash p ZZ) -> H^(n+1) (G, ZZ slash p ZZ).
$
Both these maps are conventionally called Bockstein homomorphisms#idx(
  "Bockstein homomorphism",
). $delta$ is obtained by composing $beta$ with the map induced by the
projection $ZZ -> ZZ slash p ZZ$.

#exercise[
  Show $delta$ is a derivation#idx("derivation") of the ring
  $H^* (G, ZZ slash p ZZ)$ and $delta^2 = 0$.
] <exc:bockstein-derivation>

The Bockstein provides a convenient way to reduce assertions about the
cohomology of $ZZ G$-modules to that of $(ZZ slash p ZZ = FF_p) G$-modules.

#unnumbered-example[
  Suppose $P$ is cyclic of order $p$. Then
  $
               H^n (P, ZZ) & = ZZ            && wide "for" n = 0 \
                           & = ZZ slash p ZZ && wide "for" n > 0 "and even" \
                           & = 0             && wide "for" n "odd" \
    H^n (P, ZZ slash p ZZ) & = ZZ slash p ZZ && wide "for all" n.
  $
  It follows that the short exact sequence
  $
    0 -> ZZ -> ZZ -> ZZ slash p ZZ -> 0
  $
  yields a long exact sequence which starts off
  $
    0 -> ZZ arrow.long^p ZZ -> ZZ slash p ZZ arrow.long^0 H^1 (P, ZZ) = 0
    arrow.long^(p=0) H^1 (P, ZZ) = 0                          & \
    -> H^1 (P, ZZ slash p ZZ) arrow.long^beta H^2 (P, ZZ) arrow.long^(p=0)
    H^2 (P, ZZ) -> H^2 (P, ZZ slash p ZZ) arrow.long^beta ... &
  $
  Hence, $beta^1 : H^1 (P, ZZ slash p ZZ) -> H^2 (P, ZZ)$ is an isomorphism.
  Moreover, composing with $H^2 (P, ZZ) -> H^2 (P, ZZ slash p ZZ)$ shows that
  $delta^1 : H^1 (P, ZZ slash p ZZ) -> H^2 (P, ZZ slash p ZZ)$ is also an
  isomorphism. As in Section~@sec:products-computations, a generator
  $eta in H^1 (P, FF_p) = Hom(P, FF_p)$ may be characterized by $eta(g) = 1$
  where $P = ⟨g⟩$, and then $xi = delta eta$ generates $H^2 (P, FF_p)$.

  If we put this information together with the product calculations in
  Section~@sec:products-computations, we see that for $P$ cyclic of prime order
  $p$, $H^* (P, FF_p) ≅ FF_p [eta, xi = delta eta | eta^2 = 0]$ for $p$ odd and
  $H^* (P, FF_p) ≅ FF_p [eta]$ for $p = 2$#idx(
    "cyclic group, cohomology ring of",
  ). (Indeed, the corresponding result holds for any extension $k$ of $FF_p$.)
  Similarly, $H^* (P, ZZ) = ZZ[xi | p xi = 0]$ where $xi = beta eta$, i.e. for
  positive degrees, $H^* (P, ZZ)$ is a polynomial ring over
  $FF_p = ZZ slash p ZZ$ in the degree 2 generator $xi$. (Of course, this fails
  in degree 0 where we have $ZZ$.)
]

Another useful connecting homomorphism arises from the short exact sequence
$
  0 -> ZZ -> QQ -> QQ slash ZZ -> 0.
$
For $G$ finite cyclic, we may check by direct calculation that $H^n (G, QQ) = 0$
for $n > 0$. (See also Exercise~@exc:cyclic-cohomology.) We shall see later
(Corollary~@cor:index-finite) that, if $G$ is any finite group, then for any
$G$-module $M$, $|G| H^n (G, M) = 0, n > 0$. Since $H^n (G, QQ)$ is a rational
vector space in any case, it vanishes for $n > 0$. It then follows that the
connecting homomorphisms
$
  H^n (G, QQ slash ZZ) -> H^(n+1) (G, ZZ)
$
are isomorphisms for $n > 0$. In particular, for a finite group#idx(
  "H^2(G, Z)",
  display: [$H^2 (G, ZZ)$],
  sort: "h2(g z)",
)#sidx(
  $H^2 (G, ZZ)$,
  "H^2(G,Z)",
  sort: "012",
)
$
  Hom(G, QQ slash ZZ) ≅ H^1 (G, QQ slash ZZ) ≅ H^2 (G, ZZ).
$

== The Universal Coefficient Theorem <sec:universal-coefficients>

Let $k$ be an appropriate ring, e.g. a field or a Dedekind domain, let $X$ be a
$k$-free complex, and let $M$ be any $k$-module. Then the _Universal Coefficient
Theorem_#idx("Universal Coefficient Theorem", at: <sec:universal-coefficients>)
provides two exact sequences:
$
  0 -> H_* (X) ⊗ M -> H_* (X ⊗ M) -> Tor_1^k (H_(*-1) (X), M) -> 0
$
and
$
  0 -> Ext_k^1 (H_(*-1) (X), M) -> H^* (Hom(X, M)) -> Hom(H_* (X), M) -> 0.
$
(See Hilton and Stammbach (@bib:Hilton1971, Sections V.2–3) or Mac Lane
(@bib:MacLane1963, Sections III.2, V.11) for details.) These sequences have many
interesting applications to group cohomology, but we shall restrict attention
here to the case $k$ is a field, in which the Tor and Ext terms vanish. Let $G$
be a group, $P -> k$ a $k G$-projective resolution, and $M$ a $k G$-module on
which $G$ acts trivially. Then we have
$
  P ⊗_(k G) k ⊗ M ≅ P ⊗_(k G) M \
  Hom(P ⊗_(k G) k, M) ≅ Hom_(k G) (P, M) \
  Hom_(k G) (P, k) ⊗ M ≅ Hom_(k G) (P, M).
$
The last isomorphism requires some mild finiteness assumptions on $P$ and is
defined by $f ⊗ m |-> F$ where $F(p) = f(p) m$.

With $X = P ⊗_(k G) k$, the Universal Coefficient Theorem provides isomorphisms
$
  H_* (G, M) & ≅ H_* (G, k) ⊗ M \
  H^* (G, M) & ≅ Hom(H_* (G, k), M).
$
With $X = Hom_(k G) (P, k)$, which is a _cochain complex_, we obtain
$
  H^* (G, k) ⊗ M ≅ H^* (G, M).
$
This last isomorphism is quite easy to describe. For $alpha in H^* (G, k)$, let
$f : P -> k$ be a representative cocycle. Then, if $f ⊗ m |-> F$ as above, it is
easy to check that $F in Hom_(k G) (P, M)$ is also a cocycle. Map $alpha ⊗ m$ to
the cohomology class represented by $F$.

One case which will interest us below is the following. If $k$ is a field of
characteristic $p > 0$, then we may view it as an algebra over $FF_p$. Hence, we
obtain an isomorphism
$
  H^* (G, FF_p) ⊗_(FF_p) k ≅ H^* (G, k),
$
and it is easy to see that this is an isomorphism of $k$-algebras. (Of course,
we could do the same for any field extension.) Let
$delta : H^* (G, FF_p) -> H^(* + 1) (G, FF_p)$ be the Bockstein homomorphism
defined in Section~@sec:bocksteins. This induces a $k$-linear map
$delta ⊗ Id : H^* (G, k) -> H^(* + 1) (G, k)$ which we shall also call the
Bockstein#idx("Bockstein homomorphism") and usually just denote by $delta$.

There is another way to extend the Bockstein to a map
$Delta : H^* (G, k) -> H^(* + 1) (G, k)$. To this end, construct a short exact
sequence of abelian groups
$
  0 -> k -> W_2 (k) -> k -> 0
$
as follows. Let $W_2 (k) = k times k$ _as a set._ Define a group operation on
$W_2 (k)$ by
$
  (x_0, x_1) + (y_0, y_1) = (x_0 + y_0, x_1 + y_1 - Phi(x_0, y_0))
$
where#idx("Phi(X, Y)", display: [$Phi(X, Y)$], sort: "phi(x y)")#sidx(
  $Phi(X, Y)$,
  "Phi(X,Y)",
  sort: "038",
)
$
  Phi(X, Y) = sum_(i=1)^(p-1) 1/p binom(p, i) X^i Y^(p-i)
$
is a homogeneous polynomial of degree $p$ over the field $FF_p$. Note that
formally
$
  Phi(X, Y) = ((X + Y)^p - X^p - Y^p)/p.
$
(It is also possible to give $W_2 (k)$ a ring structure so that $W_2 (k) -> k$
is a ring homomorphism. It is called the ring of truncated _Witt vectors_#idx(
  "Witt vectors",
) of length 2.)

Define a map $k -> W_2 (k)$ by $x |-> (0, x)$ and $W_2 (k) -> k$ by
$(x_0, x_1) |-> x_0$. Some tedious calculations show that $W_2 (k)$ is an
abelian group under the given operation, and the given maps fit it into a short
exact sequence. We define $Delta : H^* (G, k) -> H^(* + 1) (G, k)$ to be the
resulting connecting homomorphism.

#exercise[
  Show that the restriction of $H^* (G, k) arrow.r^Delta H^(* + 1) (G, k)$ to
  $H^* (G, FF_p) ≅ H^* (G, FF_p) ⊗_(FF_p) 1$ agrees with the Bockstein defined
  for $FF_p$. Hint: Compare the short exact sequences
  #witt-ladder
  and show that $W_2 (FF_p) ≅ ZZ slash p^2 ZZ$.
] <exc:witt-vectors>

Note that $Delta$ is not generally a $k$-homomorphism, but is instead semilinear
with respect to the Frobenius endomorphism#idx("Frobenius endomorphism")
$phi : k -> k$ defined by $phi(a) = a^p$, i.e.
$
  Delta(a alpha) = a^p Delta(alpha) wide "for" a in k, alpha in H^* (G, k).
$
However, if the field $k$ is _perfect_#idx("perfect field"), then $phi$ is an
automorphism, and if we define
$
  delta' = (phi^*)^(-1) ∘ Delta
$
where $phi^* : H^* (G, k) -> H^* (G, k)$ is induced by $phi$, then $delta'$ is
$k$-linear. Clearly, $delta'$ also restricts to the ordinary Bockstein on
$H^* (G, FF_p)$.

#exercise[
  Show that if $k$ is perfect, then $delta' = delta ⊗ Id$.
] <exc:perfect-bockstein>

== Cohomology rings of direct products and abelian groups <sec:abelian-rings>

Let $G = H times K$#idx("cohomology ring of a direct product")#idx(
  "direct product, cohomology ring of",
). Then $H^* (H, k) ⊗ H^* (K, k)$ becomes a $k$-algebra if we define
$
  (alpha ⊗ beta)(gamma ⊗ delta)
  = (-1)^(deg beta deg gamma) alpha gamma ⊗ beta delta
$
for homogeneous elements and then extend by linearity. Moreover, it is not hard
to see that the external product map#idx(
  "x: cross product",
  display: [$times$: cross product],
  sort: "times: cross product",
)#sidx($times$, "x", desc: [cross product], sort: "050")
$
  times : H^* (H, k) ⊗ H^* (K, k) -> H^* (H times K, k)
$
is an algebra homomorphism. (Choose resolutions and diagonal chain maps
$D_X : X -> X ⊗ X$ and $D_Y : Y -> Y ⊗ Y$ for $H$ and $K$ respectively, and then
use $D_X ⊗ D_Y$ followed by twisting for a diagonal map
$X ⊗ Y -> (X ⊗ Y) ⊗ (X ⊗ Y)$. The twisting introduces the sign.) In particular,
if $k$ is chosen properly, we know from our discussion of the Künneth Theorem in
Section~@sec:new-resolutions that this algebra homomorphism is a monomorphism.
In particular, if $k$ is a field, $times$ provides an algebra isomorphism
$
  H^* (H, k) ⊗ H^* (K, k) ≅ H^* (H times K, k).
$

Combining the above remarks with our discussion of cohomology rings of cyclic
groups allows us in principle to calculate the cohomology ring of any finite
abelian group#idx("abelian group, cohomology ring of").

For example, let $G = P^d$ where $P$ is cyclic of prime order $p$ so that $G$ is
_elementary abelian_#idx("abelian group, elementary")#idx(
  "elementary abelian p-groups",
  display: [elementary abelian $p$-groups],
), and let $k$ be a field of characteristic $p$. Then#idx(
  "elementary abelian group, cohomology ring of",
)
$
  H^* (G, k) ≅ H^* (P, k)^(⊗d)
$
where the tensor algebra on the right involves signs, as above, for elements of
odd degree. In particular, if $p$ is odd, we obtain
$
  H^* (G, k) & ≅ k[eta_1, xi_1] ⊗ dots.c ⊗ k[eta_d, xi_d] \
             & ≅ k[eta_1, ..., eta_d, xi_1, ..., xi_d]
$
where $deg eta_i = 1, deg xi_i = 2$, and $eta_i^2 = 0$. This may also be
rewritten
$
  H^* (G, k) ≅ k[eta_1, ..., eta_d] ⊗ k[xi_1, ..., xi_d]
$
where the first term on the right is an exterior algebra#idx("exterior algebra")
over $k$ and the second term is a polynomial algebra. As in the cyclic case, we
may take ${eta_i | i = 1, ..., d}$ to be a basis for $Hom(G, k) = H^1 (G, k)$
and $xi_i = delta eta_i$. (Just use the fact that $delta$ commutes with
homomorphisms induced by group homomorphisms and project onto the $i$th factor.)
Similarly, for $p = 2$, we have more simply
$
  H^* (G, k) ≅ k[eta_1, ..., eta_d],
$
a polynomial algebra generated by elements of degree 1. These calculations work
just as well for arbitrary finite abelian groups except for the remarks about
the Bocksteins.

If $k$ is not a field, the situation is much more involved. For $k = ZZ$, a
complete description of this cohomology _ring_ $H^* (G, ZZ)$ was first worked
out by Chapman#idx("Chapman") (@bib:Chapman1982) for abelian groups of odd order
and by Townsley Kulich#idx("Townsley Kulich") (@bib:TownsleyKulich1988) for
abelian groups of arbitrary order. For $G = P^d$ we still have a ring
monomorphism
$
  H^* (P, ZZ)^(⊗d) -> H^* (P^d, ZZ).
$
As in Section~@sec:bocksteins, $H^* (P, ZZ) = ZZ[xi | p xi = 0]$ (where
$xi = beta eta$), so $H^* (G, ZZ)$ contains a subring
$ZZ[xi_1, ..., xi_d | p xi_i = 0]$, where $xi_i = beta(eta_i), i = 1, ..., d$,
form a basis for $H^2 (G, ZZ) ≅ Hom_(ZZ) (G, FF_p) ≅ Hom(G, QQ slash ZZ)$. This
subring may also be described as the symmetric algebra $S_(ZZ) (hat(G))$ (where
$hat(G) = Hom(G, QQ slash ZZ)$) and in positive degrees it behaves like a
polynomial ring over $FF_p$ in $d$ indeterminates $xi_1, xi_2, ..., xi_d$.
