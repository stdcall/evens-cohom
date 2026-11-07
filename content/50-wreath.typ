#import "main-defs.typ": FF, Hom, Id, cor, idx, sidx, wr
#import "statements.typ": exercise, lemma, multline, proof, proposition, theorem
#import "diagrams/50-extension.typ": extension-square, induction-step

= Cohomology of wreath products <ch:wreath>

Wreath products#idx("wreath product") (defined below) seem to be ubiquitous in
group theory and its applications. They appear implicitly in the work of 19th
century group theorists, but were first defined explicitly by Polya#idx("Polya")
when studying combinatorial problems associated with classifying organic
molecules (see Polya and Read @bib:Polya1987, p.~99). They were studied
systematically in a series of papers by Kaloujnine and Krasner#idx(
  "Kaloujnine–Krasner",
) (@bib:Kaloujnine1948) and Krasner and Kaloujnine (@bib:Krasner1950,
@bib:Krasner1951a, @bib:Krasner1951b). The Sylow subgroups of symmetric groups
(Hall @bib:Hall1959, Section 5.9) are formed from wreath products, as are the
Sylow subgroups of $G l (n, FF_q)$ (and other linear groups) away from the
characteristic of the field (Weir#idx("Weir") @bib:Weir1955). The cohomology of
wreath products has played an important role in the development of the subject,
in part because of interest in the cohomology of such groups, but also because
wreath products are closely connected with the notion of transfer
(corestriction) and its generalizations. We shall explore these notions in what
follows.

== Tensor induced modules <sec:tensor-induced>

Let $G$ be a group, $H$ a subgroup of finite index, and $M$ a $k H$-module. We
wish to define a multiplicative analogue of the induced module#idx(
  "induced module",
) called the _tensor induced module_#idx("tensor induced module") or _monomial
module._#idx("monomial module") First we review the definition of the ordinary
induced module. Let $T$ be a set of left coset representatives of $H$ in $G$.
Then
$
  M "↑"_H^G = k G ⊗_(k H) M ≅ ⨁_(t in T) t k H ⊗_(k H) M ≅ ⨁_(t in T) t ⊗ M.
$
We want to describe the action of an element $g in G$ in terms of the right hand
side. Let
$
  g t = overline(g t) h_(g,t)
$
where $h_(g,t) in H$, and $overline(s)$ denotes the coset representative in $T$
for $s in G$. This action can be further described as follows. The choice of the
set $T$ yields set theoretic bijections
$
  G ≅ T times H ≅ G slash H times H,
$
and left multiplication by an element $g in G$ translates into a combination of
the permutation $pi(g) : t |-> overline(g t)$ in $cal(S)(T) ≅ cal(S)(G slash H)$
with $|T|$ permutations in $cal(S)(H)$ produced by left multiplication by the
elements $h_(g,t)$, $t in T$. With this notation, we have
$
  g(sum_(t in T) t ⊗ m_t) & = sum_(t in T) overline(g t) h_(g,t) ⊗ m_t
  = sum_(t in T) pi(g)(t) ⊗ h_(g,t) m_t \
  & = sum_(t in T) t ⊗ h_(g,pi(g)^(-1)(t)) m_(pi(g)^(-1)(t)).
$

The above discussion shows how to identify $M "↑"_H^G$ with $⨁_(t in T) M$ as a
$G$-module. We can apply the same idea to the module
$
  M^(⊗T) = ⨂_(t in T) M
$
formed by tensoring $(G : H)$ copies of $M$ over $k$. More precisely, let
$
  g(⊗_(t in T) m_t) = ⊗_(t in T) h_(g,pi(g^(-1)) t) m_(pi(g^(-1)) t).
$
It is fairly clear from the above discussion that this defines an action
although the explicit proof requires some messy calculation. The resulting
module is called the _tensor induced module_ and we denote it by#idx(
  "M^(⊗(G/H)): tensor induced module",
  display: [$M^(⊗(G slash H))$: tensor induced module],
  sort: "motimes (g/h)",
)#sidx(
  $M^(⊗(G slash H))$,
  "M^(⊗(G/H))",
  desc: [tensor induced module],
  sort: "019",
)
$
  M^(⊗(G slash H)).
$
It depends on the choice of the set $T$ of left coset representatives, but we
shall see below that choosing a different such $T$ results in an isomorphic
module.

== Wreath products and the monomial representation <sec:wreath-products>

The ideas in the previous section are clarified if we introduce the so-called
_wreath product._#idx("wreath product") Let $X$ be a set and let $S$ be a
subgroup of $cal(S)(X)$, the group of all permutations of $X$. Similarly, let
$Y$ be another set and let $H$ be a subgroup of $cal(S)(Y)$. The most important
case will be $Y = H$ with $H$ imbedded in $cal(S)(H)$ through left
multiplication. Consider those $s in cal(S)(X times Y)$ which permute the 'rows'
$x times Y$. For each such $s$, we have
$
  s(x, y) = (overline(s)(x), h_x (y)) wide "where" quad overline(s) in cal(S)(X)
  quad "and each" quad h_x in cal(S)(Y).
$
Let $cal(W)$ be the subgroup of $cal(S)(X times Y)$ for which $overline(s) in S$
and $h_x in H$ for each $x in X$. $cal(W)$ may be described as a semi-direct
product of two subgroups. First, consider the subgroup of those $s' in cal(W)$
which send each row $x times Y$ into itself by an element of $H$, i.e.
$s'(x times y) = x times h_x (y)$ with $h_x in H$. The correspondence
$s' <-> product h_x$ identifies this subgroup with $H^X$, the direct product of
$|X|$ copies of $H$ indexed by $X$. Second, consider the subgroup of all
$s'' in cal(W)$ of the form $s times Id$ for some $s in S$. This subgroup may be
identified with $S$, and its elements may be thought of as simply permuting the
rows without changing them. It is clear that $S ∩ H^X = {1}$. Moreover, $S$
normalizes $H^X$ since
$
  s^(-1)(product_(x in X) h_x) s = product_(x in X) h_(s(x))
$
for $s in S$ and $product h_x in H^X$. Finally, it is not hard to see that
$cal(W)$ is generated by $S$ and $H^X$, so we have $cal(W) = H^X ⋊ S$. We call
this group the _wreath product_#idx("wreath product") and we denote it
$S wr H$.#idx(
  "S wr H: wreath product",
  display: [$S wr H$: wreath product],
  sort: "swrh",
)#sidx($S wr H$, "S wr H", desc: [wreath product], sort: "022")

#exercise[
  Show that $cal(W)$ is a subgroup of $cal(S)(X times Y)$.
] <exc:wreath-subgroup>
_A note on notation._ The definition of wreath product commonly used in the
literature is that of Hall (@bib:Hall1959) where the assumption is made that
groups act on sets on the right and that permutations compose to the right. In
this monograph, we have found it convenient to treat permutations as functions
and have them compose to the left. This is more consistent with the commonly
used conventions in most developments of homological algebra. For that reason,
our definition is slightly different from Hall's definition, and we have used
the symbol $wr$ rather than the commonly used symbol $wreath$. (The idea was to
reverse the orientation of the symbol, and $wr$ was the closest choice.)

Let $G$ be a group and $H$ a subgroup of finite index. As above, let $T$ be a
set of left coset representatives of $H$ in $G$. Define the _monomial
representation_#idx("monomial representation")
$Phi : G -> cal(S)(G slash H) wr H$ as follows. As above
$
  g t = t_g h_(g,t) wide t_g in T, h_(g,t) in H,
$
and $t |-> t_g$ induces a permutation $s = pi(g) in cal(S)(G slash H)$.
Identifying $T$ with $X = G slash H$, define
$
  Phi(g) = pi(g) product_(t in T) h_(g,t).
$
It is easy to check that $Phi$ is a group monomorphism. Moreover, if we use a
different set $T'$ of left coset representatives, the monomorphism $Phi'$
defined from it differs from $Phi$ by an inner automorphism of
$cal(S)(G slash H) wr H$---i.e. $Phi' = u Phi u^(-1)$ for an appropriate
$u in cal(S)(G slash H) wr H$. As a consequence of this fact any functorial
construction which is unaffected by such inner automorphisms does not depend on
the set $T$.

Suppose now that $M$ is a $k H$-module. Consider as above $M^(⊗X)$. Let $H^X$
act by
$
  (product h_x) ⊗_(x in X) m_x = ⊗_(x in X) h_x m_x.
$
Similarly, let $S$ act by permuting the factors, i.e.
$
  s(⊗_(x in X) m_x) = ⊗_(x in X) m_(s^(-1) x).
$
By being exceedingly careful, the reader may check that
$
  (s(product_(x in X) h_x) s^(-1))(⊗_(x in X) m_x)
  = s(product_(x in X) h_x (s^(-1)(⊗_(x in X) m_x)))
$
so that we have an action of $S wr H$ on $M^(⊗X)$.

Let $G$ be a group, $H$ a subgroup of finite index, and $M$ a $k H$-module. Then
as $k$-modules, we have $M^(⊗G slash H) ≅ ⨂_(x in X) M$ where
$X = G slash H$.#idx(
  "M^(⊗(G/H)): tensor induced module",
  display: [$M^(⊗(G slash H))$: tensor induced module],
  sort: "motimes (g/h)",
)#sidx($M^(⊗(G slash H))$, "M^(⊗(G/H))", sort: "019") It is not hard to see that
the action of $G$ on $M^(⊗G slash H)$ defined previously factors through the
homomorphism $Phi : G -> cal(S)(G slash H) wr H$.

#proposition[
  Tensor induction has the following properties.

  + (Transitivity) If $H$ is a subgroup of $K$ and $K$ is a subgroup of $G$,
    then
    $
      (M^(⊗K slash H))^(⊗G slash K) ≅ M^(⊗G slash H).
    $
  + $(M ⊗ N)^(⊗G slash H) ≅ M^(⊗G slash H) ⊗ N^(⊗G slash H)$.
  + Let $K$ and $H$ be subgroups of $G$ and let $G = ∪_(x in D) K x H$ be a
    double coset decomposition. Then as a $K$-module obtained by restriction
    from the tensor induced $G$-module,#idx(
      "double coset formula for tensor induction",
    )
    $
      (M^(⊗G slash H)) ≅ ⨂_(x in D)
      (x^* (M)^(⊗K slash (K ∩ x H x^(-1)))).
    $
] <prop:tensor-induction>

#proof(title: [Proofs.])[
  These are tedious but quite routine calculations. The reader will be excused
  if he or she accepts them on faith. See Evens (@bib:Evens1963) for proofs.
]

If we take $M = k ⊕ A$ where $A$ is an $H$-module, then the tensor induced
module from $M$ breaks up as a sum
$
  k ⊕ A "↑"_H^G ⊕ dots.c ⊕ A^(⊗G slash H)
$
where the intermediate terms are induced from appropriate subgroups of $G$ in
the ordinary sense. To see this let $M_i$ be the sum of those terms with $i$
tensor factors equal to $A$. Let $S'$ be the subgroup of $cal(S)(G slash H)$
which fixes the set of the first $i$ elements of $X = G slash H$.
($S' ≅ cal(S)_i times cal(S)_((G:H)-i)$ where the first factor permutes the
first $i$ terms and the second factor permutes the remaining terms.) It is
possible to show that $M_i$ is the $cal(S)(X) wr H$-module induced from the
$S' wr H$-module $A^(⊗i) ⊗ k^(⊗((G:H)-i))$. Since $Phi$ is a monomorphism, we
may view $G$ as imbedded in $cal(S)(G slash H) wr H$, so the double coset
formula shows us that $M_i$ as a $G$-module breaks up as a direct sum of
submodules each of which is induced from an appropriate subgroup of $G$. For the
case $i = 1$, one may check explicitly that the action of $G$ on $M_1$ (through
$Phi$) agrees with the action on the induced module $A "↑"_H^G$ as described in
Section~@sec:tensor-induced. (Identify $1 ⊗ dots.c ⊗ a ⊗ dots.c ⊗ 1$ where $a$
is in the position indexed by $t$ with $t ⊗ a$.)

#exercise[
  Verify the above assertions about the modules $M_i$.
] <exc:tensor-induced-summands>

In order to make use of the above constructions for complexes, we need to
introduce appropriate signs#idx("sign convention") because of the permutation of
factors in the tensor product. Let $S subset.eq cal(S)(X)$ as above, and let $U$
be a $k H$-complex (or even just a graded $k H$-module.) _Suppose $X$ is
ordered._ For $s in S$, define
$
  s(⊗_(x in X) u_x) = (-1)^epsilon ⊗_(x in X) u_(s^(-1) x)
$
where
$
  epsilon = sum_(x < y) (s(x) > s(y)) deg u_x deg u_y.
$
Here we adopt the computer programming convention that
$
  (P) = cases(1 "if" P "is true", 0 "if" P "is false.")
$
It is tedious but routine to show that this defines an action which commutes
with the action of $H^X$ and also with the differential in $U^(⊗X)$. Note that
this action depends on the ordering. This is also true in the ungraded case, but
the isomorphisms which reorder the factors in a tensor product are essentially
innocuous and usually can be ignored when no signs are involved. However, the
reordering isomorphisms in the graded case will generally introduce signs. In
particular, when we carry things back to a group $G$ via a monomial
representation $Phi$, we must remember that the action of $G$ on
$U^(⊗X) = U^(⊗G slash H)$ will depend on the ordering of the set $T$ of left
coset representatives. Fortunately, for anything involving only elements of even
degree the sign will be $+1$.

== Cohomology of wreath products <sec:wreath-cohomology>

In this section, as elsewhere, we assume that $k$ is at least a Dedekind
domain#idx("Dedekind domain") so that the Künneth formulas apply.

Let $S$ be a subgroup of $cal(S)(X)$, and let $H$ be viewed as a subgroup of
$cal(S)(Y)$ with $Y = H$ as above. (We concentrate on that case, but the general
theory is essentially the same.) Let $eta : U -> k$ be a $k H$-projective
resolution. Then $eta$ induces a $k(H^X)$-projective resolution
$eta^(⊗|X|) : U^(⊗X) -> k^(⊗X) = k$. As discussed in the previous sections,
there is an action (including signs) of $S$ on $U^(⊗X)$ as a complex so that we
are in the good situation for a semi-direct product#idx(
  "semi-direct product, cohomology of",
) as discussed in Section~@sec:new-resolutions. Thus, if $epsilon : W -> k$ is a
$k S$-projective resolution, it follows that
$
  epsilon ⊗ eta^(⊗|X|) : W ⊗ U^(⊗X) -> k
$
is a $k(S wr H)$-projective resolution. Hence, if $M$ is a $k H$-module, then
$
  H^* (S wr H, M^(⊗X))
$
may be calculated#idx("wreath product, cohomology of") as the cohomology of the
complex
$
  Hom_(S wr H) (W ⊗ (U^(⊗X)), M^(⊗X)) & ≅ Hom_S (W, Hom_(H^X) (U^(⊗X), M^(⊗X))) \
                                      & ≅ Hom_S (W, Hom_H (U, M)^(⊗X)).
$
Here we use quite extensively the general assumptions we have made, e.g. Künneth
formulas apply, $U$ is finitely generated in each degree, etc. The reader should
check the details. In particular, if $k$ is a field, we obtain an important
theorem due to Nakaoka.#idx("Nakaoka")

#theorem(title: [Nakaoka])[
  Let $k$ be a field and suppose $X$ and $H$ are finite. Then
  $
    H^* (S wr H, k) ≅ H^* (S, H^* (H, k)^(⊗X)).
  $
  Moreover, the isomorphism is an isomorphism of rings provided we employ the
  usual sign conventions in defining the product on the right.
] <th:nakaoka>

#proof[
  If $k$ is a field, we can choose $U -> k$ to be a _minimal_#idx(
    "minimal resolution",
  ) resolution so that the complex $Hom_H (U, k)$ has trivial differential. It
  follows that
  $
    Hom_H (U, k)^(⊗X)
  $
  also has trivial differential. Thus the differential in the complex
  $
    Hom_S (W, Hom_H (U, k)^(⊗X))
  $
  arises entirely from the differential in $W$, and the cohomology of this
  complex is
  $
    H^* (S, Hom_H (U, k)^(⊗X)) = H^* (S, H^* (H, k)^(⊗X)),
  $
  since $Hom_H (U, k) = H^* (H, k)$.

  We leave it to the reader to prove the assertion about the product structure.
]

Note that the ring structure on the right is simply the cup product for the
cohomology of $S$ with coefficients in the $S$-ring appearing as a coefficient
module---where appropriate signs are included to deal with the effect of the
grading.

In the case that $k$ is a field, it follows from Nakaoka's theorem that
$H^* (S wr H, k)$ contains the subring
$
  H^0 (S, H^* (H, k)^(⊗X)) = (H^* (H, k)^(⊗X))^S
$
and we can pick out certain invariants of the action of $S$ which play a
specially important role. Namely, if $alpha in H^n (H, k)$ is of _even_ degree,
then
$
  alpha^(⊗|X|) = underbrace(alpha ⊗ alpha ⊗ dots.c ⊗ alpha, |X| "times")
  in H^* (H, k)^(⊗X)
$
is clearly such an invariant and we denote it
$1 wr alpha in H^(n|X|) (S wr H, k)$.#idx(
  "1 wr alpha: wreath product class",
  display: [$1 wr alpha$: wreath product class],
  sort: "1wralpha",
)#sidx(
  $1 wr alpha$,
  "1 wr alpha",
  desc: [wreath product class],
  sort: "003",
)

We can define such a class even if $alpha$ is not of even degree and/or $k$ is
not a field, but the construction is a bit more difficult. We now show how to do
it. The construction and most of what is done in this section is an adaptation
of the construction by Steenrod of the _Steenrod reduced powers_.#idx(
  "Steenrod reduced powers",
) (See Steenrod (@bib:Steenrod1962).)

Let $U -> k$ be any $k H$-resolution, and let $f : U_n -> k$ be a cocycle
representing $alpha in H^n (H, k)$. We suppose for the moment that $n$ is even,
but we will show how to drop that assumption later. Let $epsilon : W -> k$ be
the augmentation as above, and consider the cocycle
$
  epsilon wr f = epsilon ⊗ f^(⊗|X|) : W ⊗ U^(⊗X) -> k ⊗ k^(⊗X) = k.
$
We shall denote by $1 wr alpha$ the class in $H^(n|X|) (S wr H, k)$ represented
by $epsilon wr f$.

Note that $epsilon ⊗ Id$ induces a map
$
  Hom_(S wr H) (k ⊗ U^(⊗X), k) -> Hom_(S wr H) (W ⊗ U^(⊗X), k).
$
The left hand side may be identified with
$
  (Hom_H (U, k)^(⊗X))^S
$
and $f^(⊗|X|)$ is a cocycle in that complex. Its image in the cohomology of the
right hand side is the desired class. In the case that $k$ is a field the class
on the left would be exactly what we wanted. Notice, however, that
$
  H^* ((Hom_H (U, k)^(⊗X))^S) != (H^* (Hom_H (U, k)^(⊗X)))^S
$
in general which complicates the construction in the general case.

So far the construction has been fairly straightforward except perhaps for the
cumbersome notation. The tricky point is to show that $1 wr alpha$ is _well
defined_, i.e. _it depends only on $alpha$ and not on the cocycle $f$
representing $alpha$_. This point often leads people astray. The desired
independence follows from the following lemma.

#lemma(title: [Steenrod])[
  Let $F, G : U -> L$ be chain homotopic maps of $k H$-complexes. Then
  $
    Id ⊗ F^(⊗|X|), Id ⊗ G^(⊗|X|) : W ⊗ U^(⊗X) -> W ⊗ L^(⊗X)
  $
  are chain homotopic maps of $k(S wr H)$-complexes.#idx(
    "Steenrod’s Lemma",
    at: <lem:steenrod>,
  )
] <lem:steenrod>

To show that $1 wr alpha$ is well defined, we use the lemma as follows. Let $f$
and $g$ both represent $alpha in H^n (H, k)$. Let $L_n = k$ and suppose that
$L_r = 0$ for $r != n$. Then $f$ and $g$ may be viewed as chain homotopic maps
of chain complexes $U -> L$ of degree 0. It follows that $Id ⊗ f^(⊗|X|)$ and
$Id ⊗ g^(⊗|X|)$ are chain homotopic, so
$(epsilon ⊗ Id) ∘ (Id ⊗ f^(⊗|X|)) = epsilon ⊗ f^(⊗|X|)$ and
$(epsilon ⊗ Id) ∘ (Id ⊗ g^(⊗|X|)) = epsilon ⊗ g^(⊗|X|)$ are chain homotopic maps
of $W ⊗ U^(⊗X) -> L^(⊗X)$. However, the right hand side has only one component
which is in degree $n|X|$ and is isomorphic to $k$. It follows that we can
identify these maps with $epsilon wr f$ and $epsilon wr g$, and to say they are
chain homotopic is simply to say they are cohomologous since the differential in
$L$ is trivial.

#proof[
  To say $F$ and $G$ are chain homotopic is to say that there is a map
  $P : U -> L$ of degree 1 such that
  $
    G - F = d P + P d.
  $
  This statement may be translated (using a geometric analogy) as follows. Let
  $I$ be the complex with $I_0 = k p_0 ⊕ k p_1$, $I_1 = k e$, and
  $d e = p_1 - p_0$. $I$ is the chain complex of the unit interval with two
  vertices and one edge. (Note that with the augmentation $rho : I -> k$ defined
  by $rho : p_0, p_1 |-> 1$, $I$ may also be viewed as a $k N$-projective
  resolution of $k$ for $N$ the trivial group.) Given a chain homotopy as above,
  we may define a (degree 0) $k H$-map of chain complexes
  $
    tilde(P) : I ⊗ U -> L
  $
  by
  $
    tilde(P)(p_0 ⊗ u) & = F(u) \
    tilde(P)(p_1 ⊗ u) & = G(u) \
      tilde(P)(e ⊗ u) & = P(u).
  $
  It is easy to check that the chain homotopy relation is equivalent to saying
  that $tilde(P)$ commutes with the differentials. Conversely, given any such
  $tilde(P)$, we may use it to define $F, G$, and $P$.

  To prove the lemma, we need to construct a $k(S wr H)$-map
  $
    tilde(Q) : I ⊗ W ⊗ U^(⊗X) -> W ⊗ L^(⊗X)
  $
  which on $p_0 ⊗ W ⊗ U^(⊗X)$ is $F^(⊗|X|)$ and on $p_1 ⊗ W ⊗ U^(⊗X)$ is
  $G^(⊗|X|)$. We do this by first constructing an $S$-map
  $
    tilde(J) : I ⊗ W -> I^(⊗X) ⊗ W
  $
  such that
  $
    tilde(J)(p_0 ⊗ w) & = p_0^(⊗|X|) ⊗ w \
    tilde(J)(p_1 ⊗ w) & = p_1^(⊗|X|) ⊗ w.
  $
  Then $tilde(Q)$ is the composition
  #multline(
    $I ⊗ W ⊗ U^(⊗X) -> I^(⊗X) ⊗ W ⊗ U^(⊗X)$,
    $≅ W ⊗ (I^(⊗X) ⊗ U^(⊗X)) ≅ W ⊗ (I ⊗ U)^(⊗X) -> W ⊗ L^(⊗X)$,
  )
  where the first map is $tilde(J) ⊗ Id$, the next two are changes of order, and
  the last one is $Id ⊗ tilde(P)^(⊗|X|)$. This composition carries
  $p_0 ⊗ w ⊗ ⊗_(x in X) u_x$ to $p_0^(⊗|X|) ⊗ w ⊗ ⊗_(x in X) u_x$ then to
  $w ⊗ ⊗_x (p_0 ⊗ u_x)$ and then to $w ⊗ ⊗_x F(u_x)$ and similarly for $p_1$ as
  required. (Notice that we don't even have to worry about sign changes since
  each twisting involves an element of even degree.) It is easy to see that this
  is a $k(S wr H)$-map.

  To construct the desired $tilde(J)$ we argue as follows. Since $I -> k$ is a
  projective resolution for the trivial group and $k(1 times S) = k S$,
  $I ⊗ W -> k$ is a $k S$-projective resolution. Also, since $k(1^X ⋉ S) = k S$,
  $I^(⊗X) ⊗ W -> k$ is also a $k S$-projective resolution. Hence, we know there
  is a $k S$ map from one to the other, but we want to construct one with
  certain special properties. Note that $I_0 ⊗ W$ is a $k S$-subcomplex of
  $I ⊗ W$, and, using the desired formulas for $tilde(J)$, we can define a
  $k S$-map
  $
    tilde(J)' : I_0 ⊗ W -> I^(⊗X) ⊗ W
  $
  consistent with the augmentations. The trick is to show that this can be
  _extended_ to the desired map $tilde(J) : I ⊗ W -> I^(⊗X) ⊗ W$. Let
  $A = I ⊗ W$ and let $B = I^(⊗X) ⊗ W$. Write $A = A' ⊕ A''$ where
  $A' = I_0 ⊗ W$ and $A'' = I_1 ⊗ W$ is not a subcomplex. We define $tilde(J)$
  by induction on the degree $s$ in the complex $A$. For $s = 0$, $A'_0 = A_0$,
  so no extension is necessary. Suppose it has been defined for degree $s$. In
  addition, since $A''_(s+1) -> A_s -> A_(s-1)$ is trivial, the composition
  #induction-step
  is also trivial, i.e. $tilde(J)_s (d(A''_(s+1))) subset.eq d(B_(s+1))$. Since
  $A''_(s+1)$ is $k S$-projective, we can define
  $tilde(J)''_(s+1) : A''_(s+1) -> B_(s+1)$ making
  #extension-square
  commute. Then $tilde(J)_(s+1) = tilde(J)'_(s+1) ⊕ tilde(J)''_(s+1)$ clearly
  extends the map of complexes one step further.
]

The above argument shows that $1 wr alpha$ is independent of $f$, and by
extension of the argument it is not hard to see that it is independent of the
$k H$-resolution $U -> k$. It is even easier to see that it is independent of
$W$. For, suppose $epsilon' : W' -> k$ and $epsilon : W -> k$ are two
$k S$-projective resolutions. Then there is a $k S$-map $W' -> W$ consistent
with the augmentations and clearly $epsilon ⊗ f^(⊗|X|)$ is carried into
$epsilon' ⊗ f^(⊗|X|)$ by this map so that they define the same cohomology class
in $H^* (S wr H, k)$. This argument can even be generalized to the case that
$S'$ is a subgroup of $S$, and $epsilon' : W' -> k$ is a $k S'$-projective
resolution. This shows that $1 wr alpha$ is independent of the subgroup $S$ in
the sense that classes defined for different $S$ are coherently related to one
another; in particular, they are all restrictions of the class defined in
$H^* (cal(S)(X) wr H, k)$.

== Odd degree and other variations on the theme <sec:odd-degree>

In defining $1 wr alpha$ we assumed $alpha$ was of even degree to avoid sign
problems.#idx("sign convention") If $alpha in H^n (H, k)$ with $n$ odd, then we
have to modify the discussion as follows. Let $S <= cal(S)(X)$ act on
$
  tilde(k) = underbrace(k ⊗ k ⊗ dots.c ⊗ k, |X| "times")
$
by permuting the factors _and also multiplying by the sign of the permutation_.
Of course, as a $k(H^X)$-module, $tilde(k) ≅ k$. Also, if $S$ consists only of
even permutations, $tilde(k) ≅ k$ even as a $k(S wr H)$-module. (That would be
the case, for example, if $S$ were generated by a cycle of odd length, e.g.
$(1 2 dots p) in cal(S)(p)$ for $p$ odd.) In any case, for $f in Hom_H (U_n, k)$
representing $alpha$,
$
  epsilon ⊗ f^(⊗|X|) : W ⊗ U^(⊗X) -> tilde(k)
$
is a $k(S wr H)$-morphism and as such defines a class
$
  1 wr alpha in H^(n|X|) (S wr H, tilde(k)).
$
In addition, if we look at the proof that this class is well defined in the case
of even degree, we can see that with the defined action (including signs)
$L^(⊗X)$ in its single non-zero degree is isomorphic as an $S$-module to
$tilde(k)$. (Note also that Steenrod's Lemma (Lemma~@lem:steenrod) does not
depend on evenness or oddness since it works for any map of chain complexes.)

For most of what we shall be interested in, the sign is not an issue. This
includes the following cases:
+ $n$ is even;
+ $n$ is odd, $k$ is a field of odd characteristic $p$; and $S$ is generated by
  a cycle of length $p$,
+ $k$ is a field of characteristic 2 in which case signs do not matter anyway.

It is also possible to define $1 wr alpha$ for coefficient modules $M$ other
than $k$. This was done for even degrees in Evens (@bib:Evens1963). In this
case, if $alpha in H^n (H, M)$, then $1 wr alpha in H^(n|X|) (S wr H, M^(⊗X))$.

If $alpha in H^* (H, k)$ is not homogeneous but is instead a _sum_ of elements
of even degree, we can use essentially the same construction to define an
inhomogeneous class $1 wr alpha in H^* (S wr H, k)$. In particular, let $alpha$
and $beta$ be homogeneous elements of _possibly different_ even degrees $n$ and
$m$, and suppose $f$ is a cocycle representing $alpha$ and $g$ is a cocycle
representing $beta$. Then as before define $1 wr (alpha + beta)$ to be the
cohomology class represented by
$
  epsilon ⊗ (f + g)^(⊗q)
$
where $q = |X|$. By expanding this out, we obtain a sum of terms of the form
$
  epsilon ⊗ (h_(j_1) ⊗ h_(j_2) ⊗ dots.c ⊗ h_(j_q))
$
where each $h_j = f$ or $g$. The term where all $h_j = f$ is $epsilon ⊗ f^(⊗q)$,
which represents $1 wr alpha$, and similarly the term with all $h_j = g$
represents $1 wr beta$. The remaining terms can be divided into $S$-orbits
$cal(J)$. Let $S_cal(J)$ be the isotropy subgroup of a term
$
  T = epsilon ⊗ (h_(j_1) ⊗ h_(j_2) ⊗ dots.c ⊗ h_(j_q))
$
in the orbit $cal(J)$. Note that $S_cal(J) <= cal(S)_r times cal(S)_s$ where
$cal(S)_r$ permutes $r$ factors in $T$ equal $f$ and $cal(S)_s$ permutes $s$
factors equal $g$, $r + s = q$. In particular, $S_cal(J)$ does not act
transitively on $X$. It is not hard to see that the sum of the terms in the
orbit $cal(J)$ represents
$
  cor_([S_cal(J) wr H -> S wr H]) (tau)
$
where $tau in H^* (S_cal(J) wr H, k)$ is represented by $T$.

#proposition[
  Let $alpha, beta in H^* (H, k)$ of even degree. Then we have (in
  $H^* (S wr H, k)$)
  $
    1 wr (alpha + beta) = 1 wr alpha
    + sum_cal(J) cor_([S_cal(J) wr H -> S wr H]) (tau_cal(J)) + 1 wr beta.
  $
  In particular, if $S$ is cyclic of prime order $p = |X|$, we have
  $
    1 wr (alpha + beta) = 1 wr alpha + cor_([H^p -> S wr H]) (tau) + 1 wr beta
  $
  for some $tau in H^* (H^p, k)$.
] <prop:odd-degree-sum>

#proof[
  For the prime case, note that $S ∩ (cal(S)_r times cal(S)_s) = {1}$ if
  $r + s = p$ and neither $r$ nor $s$ is 0. Hence, all the subgroups
  $S_cal(J) wr H = H^p$, and the corestrictions can be combined into one term.
]

One interesting case is $alpha = 1 in k = H^0 (H, k)$ and $beta$ of positive
even degree. Note, however, that in the proposition $alpha$ and $beta$ could be
of the same degree or even both inhomogeneous of mixed degree.
