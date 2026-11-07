#import "main-defs.typ": (
  Aut, Coker, Der, Ext, FF, Hom, Id, Im, InDer, Ker, Tor, ZZ, idx, sidx,
)
#import "statements.typ": exercise, multline, proof, proposition, theorem
#import "diagrams/20-homotopy.typ": homotopy-diagram
#import "diagrams/20-derivation.typ": derivation-diagram
#import "diagrams/20-extensions.typ": extension-equivalence
#import "diagrams/20-projectives.typ": cover-isomorphism, cover-lifting

= Explicit resolutions <ch:explicit-resolutions>

It is sometimes possible to calculate cohomology efficiently by a clever choice
of resolution. This observation was originally motivated by the fact that
calculating the cohomology of a space is often facilitated by choosing an
appropriate cellular decomposition. (See Brown (@bib:Brown1982, Chapter 1).)
However, it is often possible to approach the issue purely algebraically.

== Cyclic groups <sec:cyclic-groups>

#idx("cyclic group", at: <sec:cyclic-groups>)Let $G = ⟨g⟩$ be cyclic with
generator $g$, and suppose $|G| = q$. Construct a free resolution#idx(
  "resolution",
)#idx("resolution for a cyclic group")#idx(
  "cyclic group, resolution for",
) of $k$ as follows. For each $n$ let $X_n = k G x_n$, and let
$
  epsilon(x_0) & = 1 \
     d_n (x_n) & = (g - 1) x_(n-1) wide "for" n "odd" \
               & = T x_(n-1) wide "for" n "even," n > 0,
$
where $T = 1 + g + g^2 + dots.c + g^(q-1)$. It is clear that $d d = 0$, and it
is not hard to see directly that the complex is acyclic#idx("acyclic complex")
(i.e. the augmented complex is exact). However, another way to see this is to
make use of the concept of a _contracting homotopy_#idx("contracting homotopy")
(Hilton and Stammbach @bib:Hilton1971, Section IV.3). In this case, the
$k$-module maps $eta : k -> X_0$ defined by
$
  eta(1) = x_0
$
and $s_n : X_n -> X_(n+1)$ defined by
$
  s_n (g^k x_n) & = cases(
                    (1 + g + g^2 + dots.c + g^(k-1)) x_(n+1) && quad 0 < k < q,
                    0 && quad k = 0,
                  ) && quad "for" n "even" \
  s_n (g^k x_n) & = cases(
                    0 && quad 0 <= k < q - 1,
                    x_(n+1) && quad k = q - 1,
                  ) && quad "for" n "odd"
$
provide such a contracting homotopy. This is summarized in the diagram
#homotopy-diagram
in which
$
                epsilon eta & = Id \
      eta epsilon + d_1 s_0 & = Id \
  s_(n-1) d_n + d_(n+1) s_n & = Id wide "for" n > 0.
$
It is easy to check the acyclicity of the complex from these relations. In
making explicit calculations a contracting homotopy is often useful.

Since $Hom_(k G) (k G, M) ≅ M$, it follows that the complex $Hom_(k G) (X, M)$
may be represented by
$
  dots.c -> 0 -> M limits(->)^(g-1) M limits(->)^T M limits(->)^(g-1) M
  limits(->)^T M limits(->)^(g-1) ...
$
so that
$
  H^0 (G, M) & = M^G \
  H^n (G, M) & = M^G slash T M wide "for" n "even and" n > 0 \
  H^n (G, M) & = attach(M, bl: T) slash I M wide "for" n "odd,"
$
where $attach(M, bl: T) = {m in M | T m = 0}$. These isomorphisms do not
indicate how the cohomology groups behave as functors of the argument $G$, and
that is a matter of some importance when making calculations.

#exercise[
  Show that if $G$ is a finite cyclic group and $M$ is a $G$-module, then
  $|G|H^n (G, M) = 0$ for $n > 0$. Hint: For $n$ odd, consider $|G|x - T x$ for
  $x in M$.
] <exc:cyclic-cohomology>

== Free groups <sec:free-groups>

#idx("free group", at: <sec:free-groups>)Let $F$ be a free group on a generating
set $S$. Then the augmentation ideal $I_F$ in $k F$ is free with basis
${s - 1 | s in S}$. To see this one argues as follows. For any group $G$ and
$G$-module $M$, a _derivation_#idx("derivation of a group") $f : G -> M$ is a
function satisfying
$
  f(x y) = f(x) + x f(y).
$
(Such a function is also called a _crossed homomorphism_#idx(
  "crossed homomorphism",
).) In particular, we have the _universal_ derivation $D : G -> I_G$ defined by
$D(g) = g - 1$. It is easy to see that any derivation $d : G -> M$ factors
uniquely through $D$:
#derivation-diagram
It follows that $d |-> h_d$ defines an isomorphism $Der(G, M)$#sidx(
  $Der(G, M)$,
  "Der(G, M)",
  desc: [derivations],
  sort: "048",
)#idx(
  "Der(G, M): derivations",
  display: [$Der(G, M)$: derivations],
  sort: "textrm der(g m) derivations",
) $≅ Hom_(k G) (I_G, M)$ of functors on $M$. In the case when $G = F$ is free on
$S$, any function $f : S -> M$ may be extended (necessarily uniquely) to a
derivation $d_f : F -> M$. ($d_f$ may be defined inductively using the fact that
any element of $F$ may be written uniquely as a _reduced word_#idx(
  "reduced word",
) $y_1 y_2 ... y_t$ where $y_i$ or $y_i^(-1) in S$.)

It follows from the above discussion that $I_F$ is free over $k F$ with basis
${s - 1 | s in S}$, so
$
  0 -> plus.o.big_(s in S) k F (s - 1) = I_F -> k F -> k -> 0
$
is a free resolution of $k$. Hence,
$
  H_n (F, M) & ≅ 0 wide "for" n > 1 \
  H_1 (F, M) & ≅ {sum_(s in S) m_s in plus.o.big_(s in S) M
                 | sum (s - 1) m_s = 0} \
  H_0 (F, M) & ≅ M slash [F, M].
$
See Hilton and Stammbach (@bib:Hilton1971, Section VI.5) or Brown
(@bib:Brown1982, Section IV.2) for more discussion of these points.

One very important case is $F ≅ ZZ$ free on one generator $s$. In that case
$
  H_1 (F, M) = M^F = {m in M | s m = m}.
$

If $G = F slash R$ is presented#idx("presentations") as a free group modulo a
normal subgroup of relations where $F$ is generated by $S$ and $R$ is generated
_as a normal subgroup_ by $T$, then one can start a free resolution of $k$ by a
sequence
$
  plus.o.big_(t in T) k G -> plus.o.big_(s in S) k G -> k G -> k -> 0
$
where the maps can be described quite explicitly. See Brown (@bib:Brown1982,
Section IV.2, Exercise 4c) for details.

Gruenberg#idx("Gruenberg") (@bib:Gruenberg1970, Chapter 3) describes a related
resolution derived from a presentation#idx("resolution from a presentation").
That resolution requires a set of free generators for $R$ as a _subgroup_ of
$F$---which is more difficult to arrange. However, in some interesting cases it
reduces to something more manageable (e.g. in the case of a cyclic group, it
yields the efficient resolution in the previous section).

== The bar resolution <sec:bar-resolution>

#idx("bar resolution", at: <sec:bar-resolution>)#idx(
  "resolution, bar",
  at: <sec:bar-resolution>,
)Let $G$ be a group. For each $n >= 0$, let $X_n$ be the free $k G$-module with
basis $G^n$ (the $n$-fold cartesian product of $G$.) The basis elements are
denoted
$
  [x_1|x_2|...|x_n]
$
#sidx($[x_1|x_2|...|x_n]$, "[x_1|x_2|...|x_n]", sort: "030")#idx(
  "[x_1|x_2|...|x_n]",
  display: [$[x_1|x_2|...|x_n]$],
  sort: "x_1|x_2|...|x_n",
)where, for $n = 0$, the single basis element in $X_0$ is denoted $[thick]$. The
augmentation $epsilon : X -> k$ is defined by $epsilon([thick]) = 1$. The
differentials are defined by
$
  d_n ([x_1|x_2|...|x_n]) & = x_1 [x_2|...|x_n] \
                          & wide quad + sum_(i=1)^(n-1) (-1)^i
                            [x_1|...|x_(i-1)|x_i x_(i+1)|x_(i+2) ...|x_n] \
                          & wide wide + (-1)^n [x_1|x_2|...|x_(n-1)].
$
(The formula looks more symmetric if it is assumed that there is an $x_n$ pushed
out on the right which acts trivially.) To see that the resulting complex is
acyclic, define a contracting homotopy#idx("contracting homotopy") as follows.
Define a $k$-homomorphism $sigma : k -> X_0$ by $sigma(1) = [thick]$ and
$k$-homomorphisms $s_n : X_n -> X_(n+1)$ by
$
  s_n (x[x_1|x_2|...|x_n]) = [x|x_1|x_2|...|x_n].
$
Then $epsilon sigma = Id$, $d_1 s_0 + sigma epsilon = Id$, and
$d_(n+1) s_n + s_(n-1) d_n = Id$ for $n > 0$.

The bar resolution has the advantage that it is functorial in the group $G$.
Arbitrary resolutions are of course functorial up to chain homotopy, but that is
not quite the same. The bar resolution also provides a convenient interface
where different approaches to group cohomology come together.

There is a useful modification of the bar resolution called the _normalized bar
resolution_#idx("normalized bar resolution")#idx(
  "bar resolution, normalized",
) which is defined as follows. Consider the $k G$-submodule $T_n$ of $X_n$
generated by all $[x_1|x_2|...|x_n]$ with at least one $x_i = 1$, and put
$overline(X)_n = X_n slash T_n$. A simple calculation shows that
$d_n (T_n) subset.eq T_(n-1)$, so $d_n$ induces
$overline(d)_n : overline(X)_n -> overline(X)_(n-1)$. Let $overline(X)$ denote
the resulting complex. We have $overline(X)_0 = X_0$ so we may use the same
augmentation $epsilon : overline(X)_0 -> k$. Similar reasoning applies to the
contracting homotopy, so that $epsilon : overline(X) -> k$ is a free resolution
of $k$.

The bar resolution provides the easiest way to identify low dimensional
cohomology and homology groups.

Let $C^* (G, M) = Hom_G (X, M)$ so, for $f in C^n (G, M)$,
$
  d^n f(x_1|...|x_(n+1)) & = x_1 f(x_2|...|x_(n+1)) \
  & wide quad + sum_(i=1)^n (-1)^i f(x_1|...|x_i x_(i+1)|...|x_(n+1)) \
  & wide quad + (-1)^(n+1) f(x_1|...|x_n).
$
(If we use the normalized bar resolution, then dually we restrict attention to
_normalized cocycles_#idx("normalized cocycles")#idx("cocycles, normalized"),
i.e. those which vanish when at least one argument $x_i = 1$.)

We can identify $C^0 (G, M) = M$ where $d^0 (m)(x) = (x - 1)m$, so it is clear
that $H^0 (G, M) = M^G$ as expected. Similarly, $f in C^1 (G, M)$ is a 1-cocycle
if and only if
$
  x f(y) - f(x y) + f(x) = 0,
$
which amounts to saying that $f$ is a derivation. That derivation is a
coboundary, $f = d^0 m$, if and only if $f(g) = (g - 1)m$, and those derivations
are called _inner_ derivations#idx("inner derivation")#idx(
  "derivation, inner",
). Thus
$
  H^1 (G, M) = Der(G, M) slash InDer(G, M).
$
#sidx(
  $InDer(G, M)$,
  "InDer(G, M)",
  desc: [inner derivations],
  sort: "049",
)#idx(
  "InDer(G, M): inner derivations",
  display: [$InDer(G, M)$: inner derivations],
  sort: "textrm inder(g m) inner derivations",
)In particular, if $G$ acts trivially on $M$, then
$
  H^1 (G, M) = Hom(G, M) = Hom(G slash G', M).
$
The case $n = 2$ is much more involved. $f in C^2 (G, M)$ is a 2-cocycle if and
only if
$
  x f(y|z) + f(x|y z) = f(x y|z) + f(x|y).
$
For each such cocycle we can put a group structure on the set $U = M times G$ by
defining
$
  (a, x)(b, y) = (a + x b + f(x|y), x y).
$
In this context, the cocycle is often called a _factor set_#idx("factor set").
The associative law and other group properties are consequences of the cocycle
condition. (The identity element is $(-f(1|1), 1)$.) Define a map $i : M -> U$
by $a -> (a - f(1|1), 1)$. It is not hard to check that $i$ is a monomorphism of
groups. Moreover, $(a, x) -> x$ defines an epimorphism $p : U -> G$ with
$Ker p = Im i$. Hence, $M$ may be identified with a normal subgroup of $U$ with
$U slash M ≅ G$. This information may be summarized in a short exact sequence of
groups
$
  0 -> M limits(->)^i U limits(->)^p G -> 1.
$
If two cocycles $f_1$ and $f_2$ differ by a coboundary $d^1 g$, the
corresponding $U_1$ and $U_2$ are isomorphic by an isomorphism which induces the
identity on $M$ and $G$, i.e. we have a commutative diagram
#extension-equivalence
Such extensions are called _equivalent_#idx("equivalence of group extensions").
Conversely, given a group extension#idx("group extension")
$M limits(->)^i U limits(->)^p G$ and a choice of coset representatives
$u(x) in U$ for the elements of $G$, since $i$ is a monomorphism, the formula
$
  i(x m) = u(x) i(m) u(x)^(-1)
$
defines an action of $G$ on $M$. Also, this action does not depend on the
specific choice of coset representatives since $M$ is abelian. Similarly, we may
define a 2-cocycle $f$ by
$
  i(f(x|y)) = u(x) u(y) u(x y)^(-1).
$
Thus $H^2 (G, M)$ may be identified with the set of equivalence classes of group
extensions of $G$ by $M$. The latter even has a natural group structure called
the Baer sum#idx("Baer sum") which corresponds to the operation in $H^2$. All
this is tedious but fairly routine. See Brown (@bib:Brown1982, Section IV.3) and
Hilton and Stammbach (@bib:Hilton1971, Section VI.10) for details.

The group operation in $U$ is a bit simpler to deal with if we use _normalized_
cochains, so that the cocycle associated with the extension will satisfy
$f(1|x) = f(x|1) = 0$.

There are also interpretations for $H^3 (G, M)$, but that theory is much more
involved. See Eilenberg#idx("Eilenberg") and Mac Lane (@bib:Eilenberg1947b), Mac
Lane#idx("Mac Lane") (@bib:MacLane1949), and Mac Lane (@bib:MacLane1963,
Sections IV.8–9).

The bar resolution also allows one to interpret $H_1$ and $H_2$ in some cases.
In particular, if $G$ acts trivially on $M$, we obtain
$
  H_1 (G, M) = G slash G' ⊗_ZZ M.
$
The cycle $[x] ⊗ m$ determines a class on the left which corresponds to
$x G' ⊗ m$ on the right.

It is also easy to calculate $H_1 (G, M)$ by using the long exact sequence in
homology resulting from the sequence
$
  0 -> I -> k G -> k -> 0.
$
That sequence shows that
$
  Tor_1^G (k, M) ≅ Ker{I ⊗_G M -> M}.
$
If $G$ acts trivially on $M$, then
$
  Tor_1^G (k, M) ≅ I ⊗_G M ≅ I slash I^2 ⊗ M.
$
It is easy to see that $x -> x - 1$ induces an isomorphism
$G slash G' ≅ I slash I^2$ for $k = ZZ$, and $G slash G' ⊗_ZZ k ≅ I slash I^2$
in general.

A similar argument shows that for $n > 1$
$
  Ext_(k G)^(n-1) (I, M) ≅ Ext_(k G)^n (k, M).
$
It follows that the cohomology groups (with degrees shifted by 1) may be
obtained as the right derived functors of $Der(G, M)$#idx("derivations")
$= Hom_(k G) (I, M)$. That approach has certain advantages which were exploited
by Barr#idx("Barr") and Rinehart#idx("Rinehart") (@bib:Barr1966). (See also
Rinehart (@bib:Rinehart1969) and Ratcliffe (@bib:Ratcliffe1980).) In particular,
we can use this remark to calculate the cohomology of the free product#idx(
  "free product, cohomology of",
) of two groups. For, if $G = H * K$, it follows from the definition of free
product (Hall @bib:Hall1959, Section 17.1) that
$
  Der(G, M) = Der(H, M) ⊕ Der(K, M)
$
so
$
  H^n (H * K, M) = H^n (H, M) ⊕ H^n (K, M) wide "for" n > 1.
$
This argument may also be generalized to yield a Mayer–Vietoris sequence for the
free product with amalgamation. (See Exercise~@exc:free-product-amalgamation.)

#exercise[
  Determine what the formulas for the identity and inverses look like in the
  normalized case. Also, describe $i : M -> U$. Finally, show that if $f$ is a
  (possibly non-normalized) 2-cocycle, then $f' = f - d^1 g$, where
  $g(x) = f(1|x)$, is normalized.
] <exc:normalized-cocycles>

#exercise[
  Let $M limits(->)^i U limits(->)^p G$ be a group extension. We say the
  extension splits#idx("split group extension") if there is a group homomorphism
  $h : G -> U$ such that $p h = Id$. Fix one such splitting#idx("splitting"),
  $h_0 : G -> U$. (This yields an action of $G$ on $M$ as above.) Any other
  splitting $h : G -> U$ is related to $h_0$ by $h(x) = i(g(x)) h_0 (x)$ where
  $g(x) in M$.
  + Show that $g$ is a 1-cocycle (i.e. a derivation). (The only difficulty is
    switching between multiplicative notation in $U$ and additive notation in
    $M$ without getting confused.)
  + Show that $H^1 (G, M)$ is in one-to-one correspondence with the set of
    equivalence classes of splittings#idx("equivalence of splittings")
    $h : G -> U$ where two splittings $h_1$ and $h_2$ are considered equivalent
    if they differ by an inner automorphism by an element $i(m) in i(M)$, i.e.
    $h_1 (x) = i(m) h_2 (x) i(m)^(-1)$ for $x in G$.
] <exc:splittings>

#exercise[
  Show that $Hom_k (I slash I^2, k) ≅ Ext_(k G)^1 (k, k)$.
] <exc:derivations-ext>

== Minimal resolutions <sec:minimal-resolutions>

Let $k$ be a field. Then, for $G$ finite, $R = k G$ is an artinian ring#idx(
  "artinian ring",
). Let $J$ denote the Jacobson radical of $R$. Let
$
  R = ⊕_i U_i
$
where the $U_i$ are indecomposable left ideals. In an artinian ring, any
finitely generated projective module is a direct sum of such ideals, so the
indecomposable projectives#idx("indecomposable projective") (up to isomorphism)
are the same as the indecomposable left ideals of $R$. In addition, if $U$ is an
indecomposable projective, $U slash J U$ is a simple $R$-module, and conversely
for each simple $R$-module $V$ there is an indecomposable projective $U$ such
that $U slash J U ≅ V$. Moreover, $U$ is unique in the following strong sense.
Let $epsilon : U -> V$ and $epsilon' : U' -> V$ be epimorphisms from
indecomposable projectives to $V$ with kernels $J U$ and $J U'$ respectively.
Then there is an isomorphism $phi : U -> U'$ such that
#cover-isomorphism
commutes.

In general, the theory of injective modules#idx("injective modules") parallels
that described above, but is more complicated. However, for one class of
artinian rings, the quasi-Frobenius rings#idx("quasi-Frobenius ring"), finitely
generated projectives are injective and vice versa. (That is almost the
definition of 'quasi-Frobenius'.) Thus, indecomposable projectives are also
indecomposable injectives, and dual versions of the above assertions hold true
in that each simple module is associated with an indecomposable injective
(projective) as its unique simple submodule. A group algebra over a field is
quasi-Frobenius, and moreover for group algebras the unique simple quotient
module and the unique simple submodule are the same. See Curtis and Reiner
(@bib:Curtis1981, Introduction, Section 6) or Benson (@bib:Benson1984, Section
1.4) for basic definitions and details.

Using the indecomposable projectives, we may construct a projective resolution
of a finitely generated $R$-module $M$ as follows. $M slash J M$ is a semisimple
module so it is a direct sum of simple modules. For each simple constituent
$V_i$, choose an indecomposable projective $U_i$ and an epimorphism
$U_i -> V_i$. Add these up to obtain an epimorphism $g : U -> M slash J M$ where
$U = plus.o.big_i U_i$. Note that $g$ induces
$overline(g) : U slash J U ≅ M slash J M$. Since $U$ is projective, there is an
$epsilon : U -> M$ such that the diagram
#cover-lifting
commutes. It follows that $M = Im epsilon + J M$ so by Nakayama's Lemma, we
conclude that $epsilon$ is an epimorphism. Note that
$Ker epsilon subset.eq J U$. Reasoning as in the simple case above, we can see
that these conditions characterize $U -> M$ up to isomorphism (over $M$). We
call $U -> M$ a _projective cover_#idx("projective cover of a module").

Let $P_0 = U$, and apply the same argument to $Ker epsilon$ to obtain a
projective cover $P_1 -> Ker epsilon$. Continuing in this way, we obtain a
resolution
$
  dots.c -> P_n limits(->)^(d_n) P_(n-1) -> dots.c -> P_1 limits(->)^(d_1) P_0
  limits(->)^epsilon M -> 0
$
such that $Ker epsilon = Im d_1 subset.eq J P_0$, and for $n > 0$,
$Ker d_n = Im d_(n+1) subset.eq J P_n$. Such a resolution is called a _minimal
resolution_#idx("minimal resolution"). It is not hard to see that the special
resolution of $k$ for non-trivial cyclic $p$-groups is minimal if $k$ is a field
of characteristic $p$.

Minimal resolutions are unique up to isomorphism of complexes. Indeed, suppose
that $epsilon : P -> M$ is minimal, and $eta : X -> M$ is any projective
resolution (with each $X_n$ finitely generated.) Then there exist $F : P -> X$
and $G : X -> P$ such that $F G$ and $G F$ are each chain homotopic to the
identity. However, we may modify $G$ so that $G_n F_n = Id$ for each $n >= 0$.
To see this note that, for $n = 0$, the image of $T_n = G_n F_n - Id$ is
contained in $J P_n$, and since $J$ is nilpotent, it is not hard to see that
$G_n F_n = Id + T_n$ is invertible. Replacing $G_n$ by $(Id + T_n)^(-1) G_n$
yields $G_n F_n = Id$. This process may be continued inductively. It follows
that, as complexes,
$
  X ≅ P ⊕ Y,
$ <eq:minimal-splitting>
where $Y$ is a projective resolution of 0. If $X -> M$ is also minimal, the same
argument applies to $F G$, so $X ≅ P$ as complexes over $M$.

The advantage of using a minimal resolution is that if $W$ is any _simple_
module, then the differentials in the complexes $Hom_R (P, W)$ and $P ⊗_R W$ are
trivial. For example, if $f in Hom_R (P_n, W)$, then
$f(J P_n) = J f(P_n) subset.eq J W = 0$ so $d^n f = f d_(n+1) = 0$, and a
similar argument works for tensor products. Hence,
$
  Tor_n^R (M, W) & = P_n ⊗_R W \
  Ext_R^n (M, W) & = Hom_R (P_n, W).
$
Each $P_n$ is a sum of indecomposable projectives $U_i$ with
$U_i slash J U_i = V_i$ simple, and for each such summand
$Hom_R (U_i, W) ≅ Hom_R (V_i, W)$. By Schur's Lemma, the latter is trivial
unless $V_i ≅ W$ in which case it is a division algebra over $k$, usually just
$k$ itself. Similar remarks apply to the calculation of $Tor$.

To exploit minimal resolutions#idx("minimal resolution"), one must know quite a
lot about the modular representation theory of the group $G$. Benson#idx(
  "Benson",
) and Carlson#idx("Carlson") have derived some very interesting results by this
approach building on earlier work of Alperin#idx("Alperin").

#exercise[
  Let $G$ be a finite group and $k$ a field. Let $M$ be a finitely generated
  $k G$-module. The _socle_#idx("socle") $S(M)$ is defined to be the maximal
  semisimple submodule of $M$. It may also be characterized as
  ${x in M | J x = 0}$. Show that there is an imbedding $i : M -> U$ in a
  finitely generated injective module $U$ such that $i(S(M)) = S(U)$. Show that
  $U$ is unique up to an isomorphism over $M$. $M -> U$ is called an _injective
  hull_#idx("injective hull").
] <exc:injective-hull>

#exercise[
  Let $G$ be a finite group and $k$ a field.
  + Suppose $M$ is a finitely generated $k G$-module without non-trivial
    projective summands. Show that if $U -> M$ is a projective cover with kernel
    $K$, then $K -> U$ is an injective hull. Conversely, let $K$ be finitely
    generated without non-trivial projective (i.e. injective) summands, and
    suppose $i : K -> U$ is an injective hull. Show that $U -> Coker i$ is a
    projective cover. (Curtis and Reiner @bib:Curtis1981, Introduction, Theorem
    6.31.)
  + Suppose $M$ is a finitely generated $k G$-module without non-trivial
    projective summands. Show that the same is true for each $Im d_i$ in its
    minimal resolution#idx("minimal resolution").
  + Using (a) and (b), show that the minimal resolution for any finitely
    generated module $M$ without non-trivial projective summands is completely
    determined by any $Im d_i$.
] <exc:minimal-resolution-uniqueness>

If $G$ is a $p$-group#idx("p-group", display: [$p$-group], sort: "pgroup"), the
situation is simpler than in general. The reason is that for $k$ a field of
characteristic $p > 0$, there is only one simple $k G$-module, namely $k$ itself
with trivial action. (To prove this, show by induction on $|G|$ that
$M^G != {0}$. The case $|G| = p$ follows by noting that, for $g$ a generator of
$G$ and any $x in M$, there is a least power $i$ such that $(g - 1)^i x = 0$,
whence $(g - 1)^(i-1) x in M^G$.) It follows that if $G$ is a $p$-group, the
Jacobson radical is the augmentation ideal, the only indecomposable projective
is $k G$ itself, and every projective (injective) is free#idx(
  "p-group, projective module",
  display: [$p$-group, projective module],
  sort: "pgroup projective module",
).

We shall use some of these ideas in a fairly trivial way to prove a famous
theorem of Golod#idx("Golod") and Safarevic#idx("Safarevic") (@bib:Golod1964)
which was used to settle negatively an important conjecture in algebraic number
theory about class field towers#idx("class field tower"). Their theorem relates
$dim H^2 (G, FF_p)$ and $dim H^1 (G, FF_p)$ which are important invariants in
the theory of presentations of finite $p$-groups. We give a version of the
theorem due to Roquette#idx("Roquette") (@bib:Roquette1967).

#theorem[
  Let $G$ be a non-trivial finite $p$-group, and $k = FF_p$. Let
  $
    d & = dim_k H^1 (G, k) \
    r & = dim_k H^2 (G, k).
  $
  Then
  $
    r > d^2 slash 4.
  $
] <th:golod-shafarevich>

#proof[
  Let $R = k G$. As mentioned above, the only indecomposable projective is $R$
  itself, and its Jacobson radical is the augmentation ideal $I$. Hence, the
  minimal resolution#idx(
    "p-group, minimal resolution for",
    display: [$p$-group, minimal resolution for],
    sort: "pgroup minimal resolution for",
  ) of $k$ starts off
  $
                   0 -> I -> R -> k -> 0 & \
    Q limits(->)^g P limits(->)^f I -> 0 &
  $
  where $P = P_1$ has rank $d$ over $k G$ and $Q = P_2$ has rank $r$. Let
  $Q_j = g^(-1) (I^j P)$ for $j = 0, 1, ...$ so that we have exact sequences
  $
    Q_j -> I^j P -> I^(j+1) -> 0.
  $
  Note that $Q_0 = Q$ and, since $Im g = Ker f subset.eq I P$, $Q_1 = Q$.
  Tensoring with $k$ yields
  $
    Q_j slash I Q_j -> I^j P slash I^(j+1) P -> I^(j+1) slash I^(j+2) -> 0,
  $
  and it is easy to see that $I Q_j subset.eq Q_(j+1)$ and
  $
    0 -> Q_j slash Q_(j+1) -> I^j P slash I^(j+1) P
    -> I^(j+1) slash I^(j+2) -> 0
  $
  is exact. Let $d_j = dim I^j slash I^(j+1)$ and $e_j = dim Q_j slash Q_(j+1)$.
  Note that since $I^0 = k G$, $d_0 = 1$. Since $P slash I P ≅ I slash I^2$,
  $d_1 = d$. Since $P$ is free of rank $d$, the above sequence tells us that
  $
    e_j + d_(j+1) = d d_j wide "for" j = 0, 1, ... .
  $ <eq:dimension-equality>
  Iterating the above inclusion shows that $I^j Q subset.eq Q_(j+1)$ so that
  $
    dim Q slash I^j Q >= dim Q slash Q_(j+1).
  $
  So by adding up dimensions of the factors, we have
  $
    r(d_0 + dots.c + d_(j-1)) >= e_0 + dots.c + e_j wide "for" j >= 1.
  $ <eq:poincare-inequality>
  Form the Poincaré series#idx("Poincaré series")
  $
    e(t) & = sum_j e_j t^j \
    d(t) & = sum_j d_j t^j.
  $
  Note that these are in fact polynomials since $I$, being the Jacobson radical
  of $k G$, is nilpotent and the $d$'s and $e$'s vanish for large $j$. From the
  dimension equality @eq:dimension-equality, using $d_0 = 1$, we have
  $
    e(t) + (d(t) - 1) slash t = d d(t) wide "or" \
    e(t) = ((d t - 1) d(t) + 1) slash t.
  $
  The coefficient of $t^j$ in $e(t) slash (1 - t)$ is $e_0 + dots.c + e_j$, and
  similarly for $d(t)$. Since $e_0 = 0$, it follows from @eq:poincare-inequality
  that
  $
    r t d(t) slash (1 - t) >= e(t) slash (1 - t)
  $
  for all $0 < t < 1$. Hence,
  $
    r t d(t) >= ((d t - 1) d(t) + 1) slash t wide "or" \
    (r t^2 - d t + 1) d(t) >= 1
  $
  for $0 < t < 1$. Since $d(t) > 0$ in that range, the quadratic coefficient
  must be positive there. However, its minimum occurs at $t = d slash 2r$ which
  also lies in the interval. For, if $q = dim k G$, consideration of the
  sequence
  $
    Q -> P -> I -> 0
  $
  shows that
  $
    r q + q - 1 >= d q wide "or" \
    r >= d - 1 + 1 slash q wide "or" \
    r >= d
  $
  since both are integers. Hence, the discriminant must be negative, i.e.
  $
    d^2 - 4r < 0
  $
  which gives the desired inequality.
]

#exercise[
  Let $G$ be a non-trivial finite $p$-group, and let $k$ be a field of
  characteristic $p$ with $G$ acting trivially.
  + Show that $H^n (G, k) != 0$ for $n >= 0$. Hint: Use a minimal resolution.
  + Let $M$ be a finitely generated $k G$-module. Show that $M$ is projective
    (i.e. free) if and only if $H^n (G, M) = 0$ for at least one $n > 0$. Hint:
    Develop the theory of minimal injective resolutions. Alternatively, relate
    $Ext_(k G)^* (M^*, k)$ to $Ext_(k G)^* (k, M)$.
] <exc:minimal-resolution-cohomology>

== Building new resolutions from old resolutions <sec:new-resolutions>

We shall assume henceforth that the base ring $k$ is a principal ideal
domain#idx("principal ideal domain"), but essentially everything we do will go
through for Dedekind domains with minor modifications. The most important
examples are $k = ZZ$ or $k$ a field. Let $A$ and $B$ be $k$-free chain
complexes, i.e. assume each homogeneous component is $k$-free. Make $A ⊗ B$ into
a double complex as usual by defining
$
   d'(a ⊗ b) & = d a ⊗ b \
  d''(a ⊗ b) & = (-1)^(deg a) a ⊗ d b.
$
Then $d = d' + d''$ is the differential of the associated single complex#idx(
  "tensor product complex",
). The Künneth formula#idx(
  "Künneth Theorem",
  sort: "kunneth theorem",
) tells us that there is an exact sequence
$
  0 -> H_* (A) ⊗ H_* (B) -> H_* (A ⊗ B) -> Tor_1^k (H_* (A), H_* (B)) -> 0
$
from which we may calculate the homology of the associated single complex. The
left hand map is defined as follows: if $a$ and $b$ are cycles, then
$
  c l s(a) ⊗ c l s(b) |-> c l s(a ⊗ b).
$
The right hand map is much trickier to define and it lowers the total degree
by 1. Moreover, the right hand map splits, but not functorially. (See Mac Lane
(@bib:MacLane1963, Section V.10).)

Suppose now that $G$ and $H$ are groups and $epsilon : X -> k$ and
$eta : Y -> k$ are projective resolutions for $G$ and $H$ respectively. One way
to assert the acyclicity of the resolutions is to say that
$epsilon_* : H_* (X) ≅ k$ and $eta_* : H_* (Y) ≅ k$. Since $k G$ is $k$-free, it
follows that $X$ and $Y$ are $k$-free complexes. Hence, the Künneth formula and
the fact that $Tor_1^k (k, -) = 0$ tells us that
$H_* (X) ⊗ H_* (Y) ≅ H_* (X ⊗ Y)$, from which we can deduce that $epsilon ⊗ eta$
induces an isomorphism of the latter homology group with $k$ so that $X ⊗ Y$ is
an acyclic complex over $k$. Also, since $k(G times H) ≅ k G ⊗ k H$, it follows
by considering direct summands that $X ⊗ Y -> k$ is a $k(G times H)$-projective
resolution#idx("resolution for a direct product"). (Note that this argument
would have worked for projective resolutions of any $k$-free modules, so it
would always work if $k$ is a field, but not necessarily otherwise.)

It is clearly appropriate to use this construction to investigate the homology
or cohomology of direct products#idx("direct product, cohomology of"). We
illustrate some typical arguments for cohomology. Let $M$ be a $k G$-module and
$N$ a $k H$-module. We shall _assume_ that the resolution $X$ (similarly $Y$)
has been chosen to be _finitely generated as a $k G$-module ($k H$-module) in
each degree_. This is always possible for finite groups and is usually possible
for other interesting classes of groups. In this case, the map of complexes
$
  Hom_G (X, M) ⊗ Hom_H (Y, N) -> Hom_(G times H) (X ⊗ Y, M ⊗ N)
$
defined by
$
  f ⊗ g |-> f times g
$
#sidx($f times g$, "f x g", sort: "053")#idx(
  "f x g",
  display: [$f times g$],
  sort: "ftimesg",
)where
$
  (f times g)(x ⊗ y) = f(x) ⊗ g(y)
$
is an isomorphism. It follows that
$
  H^* (G times H, M ⊗ N) = H^* (Hom_G (X, M) ⊗ Hom_H (Y, N)).
$
_Assume further_ that $M$ or $N$ is $k$-free so that one of the complexes in the
product on the right is $k$-free. Then, we may apply the Künneth formula again
to conclude that there is a split exact sequence
#multline(
  $0 -> H^* (G, M) ⊗ H^* (H, N) -> H^* (G times H, M ⊗ N)$,
  $-> Tor_1^k (H^* (G, M), H^* (H, N)) -> 0.$,
)
Because we are dealing with cohomology (and using the formal relation
$C^n = C_(-n)$), the map on the right _raises_ degree by 1. In particular, if
$k$ is a field, we obtain an isomorphism
$
  H^* (G, M) ⊗ H^* (H, N) ≅ H^* (G times H, M ⊗ N).
$
These remarks suffice to calculate the cohomology of abelian groups#idx(
  "abelian group, cohomology of",
). Suppose, for example, that $P$ is cyclic of prime order $p$ and $G = P^d$ is
an elementary abelian $p$-group. If $k$ is a field, we conclude immediately that
$
  H^* (G, k) ≅ H^* (P, k)^(⊗d) = overbrace(
    H^* (P, k) ⊗ H^* (P, k) ⊗ dots.c ⊗ H^* (P, k),
    d "times"
  )
$
and, since we calculated $H^* (P, k)$ in Section~@sec:cyclic-groups, we can
calculate the cohomology of the direct product $P^d$.

If $k$ is not a field (but still a PID), the situation is more complicated. Let
$G = P^d$ as above, and let $X -> k$ be the $k P$-free resolution introduced
earlier in Section~@sec:cyclic-groups. Then $H^* (G, k)$ is determined by
calculating the cohomology of the cochain complex $Hom_(k P) (X, k)^(⊗d)$.
However, for each $n$, $Hom_P (X_n, k) ≅ k$ and, since $P$ acts trivially on
$k$, the differentials alternate between the zero map and the map which
multiplies by the order $p$ of $P$. That gives us a very explicit complex in
which it is possible to make detailed calculations. Of course, we could just use
the Künneth Theorem as above, but the approach just outlined gives more precise
information.

The above method works just as well for any finitely generated abelian group.
The case $ZZ^d$ is specially simple, and it is left for the reader to
investigate as an exercise. For finite abelian groups, the answer is similar to
that for $P^d$ except that if the cyclic factors have different orders, the
torsion terms can become rather complicated.

The next case to consider is that of _semi-direct products_#idx(
  "semi-direct product",
)#idx(
  "resolution for a semi-direct product",
). Suppose then that $G$ and $H$ are groups and a homomorphism
$alpha : G -> Aut(H)$ is specified. Write $g(h) = alpha(g)(h)$ for $g in G$,
$h in H$. Then the semi-direct product $U = H ⋊ G$ consists of all pairs
$(h, g)$ with the law of composition
$
  (h_1, g_1)(h_2, g_2) = (h_1 g_1 (h_2), g_1 g_2).
$
If $H$ is abelian and written additively, it is sometimes useful to think of
$H ⋊ G$ as consisting of all 'matrices'
$
  mat(delim: "[", g, h; 0, 1)
$
where a suitable interpretation of matrix multiplication gives the proper
operation. If $H = V$ is a vector space and $G$ is a subgroup of $G l (V)$, then
we have a bona fide matrix representation of this form.

Let $W -> k$ be a $k G$-projective resolution, and suppose $X -> k$ is a
$k H$-projective resolution _on which $G$ acts_ in a manner consistent with its
action on $H$, i.e. the augmentation and differential are $G$-maps and
$g(h x) = g(h) g x$ for $g in G$, $h in H$, $x in X$. For example, if $X$ is the
bar resolution for $H$, we may define such a $G$-action by
$
  g(h[h_1|h_2|...|h_n]) = g(h)[g(h_1)|g(h_2)|...|g(h_n)].
$
It is easy to check that the differential and augmentation in the bar resolution
are $G$-maps.

Given $W$ and $X$, as above, we make $W ⊗ X$ into a $H ⋊ G$-complex by defining
$
  (h, g)(w ⊗ x) = g w ⊗ h(g x),
$
and as above, it is an acyclic complex over $k$.

#proposition[
  If $U$ is a projective $k G$-module and $V$ is a projective $k H$-module on
  which $G$ acts as above, then $U ⊗ V$ is a projective $k(H ⋊ G)$-module.
] <prop:projective-semi-direct>

#proof[
  We have a natural equivalence of functors on the category of $H ⋊ G$-modules
  $M$
  $
    Hom_(H ⋊ G) (U ⊗ V, M) ≅ Hom_G (U, Hom_H (V, M))
  $
  defined by $f |-> F$ where $f(u ⊗ v) = F(u)(v)$. It is left to the reader to
  check the required details. Since $V$ is $k H$-projective, the functor
  $Hom_H (V, -)$ is exact, and since $U$ is $k G$-projective the same is true of
  $Hom_G (U, -)$. Thus $Hom_(H ⋊ G) (U ⊗ V, -)$ is exact since it is the
  composite of two exact functors; hence $U ⊗ V$ is $k(H ⋊ G)$-projective.
]

It follows that $W ⊗ X -> k$ is a $k(H ⋊ G)$-projective resolution and we even
have the isomorphism of complexes
$
  Hom_(H ⋊ G) (W ⊗ X, M) ≅ Hom_G (W, Hom_H (X, M)).
$
This isomorphism is not nearly as useful as the corresponding isomorphism for
direct products since there are no general theorems which help us compute the
cohomology on the right. However, suppose $Hom_H (X, M)$ has a trivial
differential. That might be the case, for example, if $k$ were a field and
$X -> k$ were constructed starting with minimal resolutions. Then
$H^* (Hom_H (X, M)) = Hom_H (X, M)$, so we can conclude
$
  H^* (H ⋊ G, M) ≅ H^* (G, Hom_H (X, M)) = H^* (G, H^* (H, M)).
$
In fact, one can rarely find a minimal $H$-resolution on which $G$ acts, but
sometimes one can build up such an $H$-resolution by piecing together minimal
resolutions. The only important application of this principle is to wreath
products#idx("wreath product"), which we shall investigate in due course.

#exercise[
  Let $G$ be a group, and take $M = k = FF_p$. Define
  $
    h_G (t) = sum_(n=0)^infinity dim_k H^n (G, k) t^n.
  $
  $h_G (t)$ is sometimes called the _Poincaré series_#idx("Poincaré series") of
  $G$. Show that for $G$ an elementary abelian $p$-group of rank $d$,
  $h_G (t) = 1 slash (1 - t)^d$.
] <exc:poincare-series>
