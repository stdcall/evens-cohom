#import "main-defs.typ": (
  Aut, Ext, FF, Hom, Id, Im, Ker, ZZ, cor, idx, inf, res, sidx, wr,
)
#import "statements.typ": (
  corollary, exercise, lemma, multline, proof, proposition, theorem,
  unnumbered-example,
)
#import "diagrams/70-lhs.typ": (
  extensions-square, fundamental-square, quotient-square, sylow-extensions,
  sylow-fundamental,
)

= Spectral sequences <ch:spectral>

== The spectral sequence of a double complex <sec:double-complex>

Spectral sequences#idx("spectral sequence") play an important role in group
cohomology because they provide a means of reducing cohomology in a complex
situation to the cohomology of constituents. The most important spectral
sequence for us will be the Lyndon–Hochschild–Serre (LHS) spectral sequence#idx(
  "LHS spectral sequence",
) which relates the cohomology of a group to that of a normal subgroup and that
of the factor group.#idx("spectral sequence of a group extension") We have seen
two special cases of this situation. The Künneth Theorem#idx("Künneth Theorem")
relates the cohomology of $K times H$ to that of $K$ and $H$; in particular if
$k$ is a field, then
$
  H^* (K times H, k) ≅ H^* (K, k) ⊗ H^* (H, k).
$
Similarly, if $k$ is a field, Nakaoka's Theorem#idx("Nakaoka")
(Theorem~@th:nakaoka) tells us that the cohomology of the semi-direct product
$S wr H = S ⋉ H^(|X|)$ is given by
$
  H^* (S ⋉ H^(|X|), k) ≅ H^* (S, H^* (H^(|X|), k)) ≅ H^* (S, H^* (H, k)^(⊗X)).
$
In general, if $G$ is a group, $H$ a normal subgroup, and $M$ a $k G$-module,
there is a spectral sequence approximating $H^* (G, M)$ which starts with
$
  H^* (G slash H, H^* (H, M)).
$

The reader should be familiar with the notion of a spectral sequence and how
such a sequence is associated with the cohomology of a filtered complex.#idx(
  "filtered complex",
) There are many good expositions of this subject. (See for example Mac Lane
(@bib:MacLane1963, Chapter XI) and Hilton and Stammbach (@bib:Hilton1971,
Chapter VIII).) Almost every spectral sequence used in this monograph will arise
from a double complex, so we shall review the theory in that context. The reader
who is uneasy with spectral sequences could start with the review and then check
the references for details.

Let $A = {A^(p,q), d', d''}$ denote a double (cochain) complex.#idx(
  "double complex",
) By this we mean that $d'$ is a map of bidegree $(1, 0)$, $d''$ is a map of
bidegree $(0, 1)$, $d'^2 = d''^2 = 0$, and $d' d'' + d'' d' = 0$. We let
$A^n = ⨁_(p+q=n) A^(p,q)$, and $d = d' + d''$ so that ${A^n, d}$ is a single
complex. When we talk about the cohomology of $A$, we mean the cohomology of
this associated single complex. In essentially everything we shall do, we can
assume the non-zero components of $A$ are restricted to one of the quadrants of
the $p, q$-plane --- usually the first quadrant. _In what follows assume unless
otherwise specified_ that $A^(p,q)$ vanishes outside the first quadrant. Think
of $d'$ going horizontally, $d''$ going vertically, and $A^n$ obtained by adding
up along the line $p + q = n$.

The cohomology of $A$ may be approximated as follows. First, calculate the
cohomology $H''(A)$ with respect to the vertical differential. Since
$d' d'' = -d'' d'$, the horizontal differential $d'$ induces a differential on
$H''(A)$ and we may then compute its cohomology $H' H''(A)$. (Of course, we can
also do this in the other order $H'' H'(A)$ but the results will not generally
be the same.) If the cohomology $H^* (A)$ of the associated single complex is
$H' H''(A)$, there is not much else to do, but that is seldom the case. More
commonly, we need to extend this process so as to approximate $H^* (A)$. To see
how to do this, first consider in detail how $H' H''(A)$ is computed. Start in
the $(p, q)$ position. Let $a^(p,q)$ be a _vertical_ cocycle, i.e.
$d'' a^(p,q) = 0$. It defines a class in $H''(A)$ modulo the image under $d''$
of elements in the $(p, q - 1)$ position. For $a^(p,q)$ to represent a
(_horizontal_) cocycle in $H''(A)$ under $d'$, it must be true that $d' a^(p,q)$
(which sits at coordinates $(p + 1, q)$) is the image under $d''$ of an element
$a^(p+1,q-1)$ with coordinates $(p + 1, q - 1)$. Thus
$
  d(a^(p,q) - a^(p+1,q-1)) = -d' a^(p+1,q-1) in A^(p+2,q-1),
$
so the expression $a^(p,q) - a^(p+1,q-1)$ is a cocycle modulo everything two
steps to the right of the $(p, q)$ position. Similarly, it represents a
coboundary in $H''(A)$ under $d'$ if there are elements $b^(p-1,q)$ and
$b^(p,q-1)$ such that
$
  d'' b^(p-1,q) & = 0 \
   d' b^(p-1,q) & = d'' b^(p,q-1) + a^(p,q)
$
i.e.
$
  d(b^(p-1,q) - b^(p,q-1)) ≡ a^(p,q)
$
modulo everything two steps to the right of coordinates $(p - 1, q)$ or one step
to the right of coordinates $(p, q)$.

It is now clear how to extend this approximation procedure. (We shall use the
general approach of Mac Lane (@bib:MacLane1963) but with slightly different
notation.) Filter the complex $A$ by letting $F^p A$ be the double subcomplex
whose components to the left of the $p$th column are zero, i.e.
$
  F^p A^n = ⨁_(p' >= p) A^(p', n-p').
$
Note that $F^0 A^n = A^n$, and $F^p A^n = 0$ for $p > n$ since that takes us out
of the first quadrant. Let $C_r^(p,q)$ be the set of those elements in
$F^p A^(p+q)$ for which the _total_ differential belongs to $F^(p+r) A^(p+q+1)$.
Each such element should be visualized as a sum of components along the line
$p + q = n$, starting at the $(p, q)$ position, going down and to the right, and
such that the vertical and horizontal differentials cancel _within the band_
$p <= p' < p + r$. Note that the total differential of such an element lies in
$F^(p+r) A^(n+1)$, i.e. it starts at coordinates $(p + r, q - r + 1)$. Define
#idx(
  "E_r^(p,q): spectral sequence term",
  display: [$E_r^(p,q)$: spectral sequence term],
  sort: "erpq",
)#sidx($E_r^(p,q)$, "E_r^(p,q)", desc: [spectral sequence term], sort: "007")
$
  E_r^(p,q) = frac(
    C_r^(p,q) + F^(p+1) A^(p+q),
    d(C_(r-1)^(p-r+1,q+r-2)) + F^(p+1) A^(p+q)
  ).
$
From the above discussion, one is not surprised to learn that $d$ induces
morphisms
$
  d_r^(p,q) : E_r^(p,q) -> E_r^(p+r,q-r+1)
$
satisfying $d_r^2 = 0$. Also, if we compute the cohomology of the resulting
complex, it turns out that
$
  H(E_r, d_r) = E_(r+1),
$
i.e. $E_(r+1)^(p,q) = Ker d_r^(p,q) slash Im d_r^(p-r,q+r-1)$. The reader should
carefully study the diagram implicit in the above discussion to understand the
structure of a representative $a$ of an element in $E_r^(p,q)$. Note that each
such representative $a$ defines an element in a _subquotient_ of $A^(p,q)$ at
its upper left $(p, q)$, but its extended structure to the right of $(p, q)$ is
important in calculating $d_r$. In particular, $d a in F^(p+1) A$ represents
$d_r$ of the element represented by $a$.

For each fixed position $(p, q)$ the differentials $d_r^(p,q)$ which start there
and the differentials $d_r^(p-r,q+r-1)$ which end there must vanish for $r$
sufficiently large since they either start or end outside the first quadrant. It
follows that each $E_r^(p,q)$ eventually stabilizes at a common value which we
denote $E_∞^(p,q)$. Note, however, that the value of $r$ at which stabilization
occurs usually depends on $p$ and $q$ and there may not be any single $r$ such
that $E_r = E_∞$ for all $(p, q)$. Suppose now that $a in A^n$ is a cocycle
which starts at $A^(p,q)$ where $p + q = n$; i.e. $a in F^p A^n$ but
$a in.not F^(p+1) A^n$ and $d a = 0$. Clearly, $a$ determines an element of
$E_r^(p,q)$ for every $r >= 1$, and $d_r$ is zero on that element, so $a$
determines an element of $E_∞^(p,q)$. In other words, we have a morphism
$
  F^p H^(p+q) (A) = Im{H^(p+q) (F^p A) -> H^(p+q) (A)} -> E_∞^(p,q)
$
which is an epimorphism. Moreover, it is not hard to see that its kernel is
$F^(p+1) H^(p+q) (A)$. Thus, $H^* (A)$ is filtered by $F^p H^* (A)$ and
$
  F^p H^n (A) slash F^(p+1) H^n (A) ≅ E_∞^(p,q) (A).
$
Thus, the spectral sequence only gives us information about $H^* (A)$ modulo
this filtration.

The above constructions and definitions are completely natural with respect to
whatever you might reasonably want to do with a double complex. In particular,
suppose we have a multiplicative structure. For example, $A$ might be a doubly
graded algebra such that $d'$ and $d''$ are both derivations with respect to the
_total_ degree. (More generally, we might have three double complexes $A$, $B$,
and $C$, and a pairing $A ⊗ B -> C$ with appropriate properties for the
differentials.) Then, it is easy to see that the multiplicative structure is
inherited at each stage of the spectral sequence, the $d_r$ are derivations, and
all the relevant morphisms are consistent with the multiplicative structures.
Notice in particular that if $A$ is a doubly graded algebra, then the spectral
sequence gives us information about the associated graded ring#idx(
  "associated graded ring",
) $G r(H^* (A))$.

== The LHS spectral sequence of a group extension <sec:lhs>

#idx("group extension", at: <sec:lhs>)#idx(
  "group extension, spectral sequence of",
  at: <sec:lhs>,
)#idx("spectral sequence of a group extension", at: <sec:lhs>)Let $G$ be a
group, $H$ a normal subgroup, and $M$ a $k G$-module. We shall construct a
spectral sequence with $E_2$ term $H^* (G slash H, H^* (H, M))$ and with $E_∞$
term $G r(H^* (G, M))$ (for a suitable filtration of $H^* (G, M)$.) This
spectral sequence was anticipated by Lyndon (@bib:Lyndon1948), and it was worked
out in detail by Hochschild and Serre (@bib:Hochschild1953). Their constructions
were based on the bar resolution so were quite involved and left some issues
unresolved. (See Evens (@bib:Evens1975, Section 4) and Beyl (@bib:Beyl1981).)
Our approach is based on an appropriate double complex and is relatively
straightforward.

We form a double complex as follows. Let $X -> k$ be a $k G$-projective
resolution and let $Y -> k$ be a $k(G slash H)$-projective resolution. Then
$X -> k$ is also a $k H$-projective resolution. Recall from
Section~@sec:definitions that $G$ acts on $Hom_H (X, M)$ by
$(g f)(x) = g(f(g^(-1) x))$, and since $H$ then acts trivially, we may view
$Hom_H (X, M)$ as a $k(G slash H)$-complex. Form the double complex
$
  A = Hom_(G slash H) (Y, Hom_H (X, M)).
$
As in Section~@sec:sign-conventions,
$
   d' & = Hom_(G slash H) (d_Y, Hom_H (Id, Id)) \
  d'' & = Hom_(G slash H) (Id, Hom_H (d_X, Id)),
$
but by the Cartan–Eilenberg sign convention#idx("sign convention") there is an
implied _sign_ on the right hand side of the definition of $d''$. (It is
$(-1)^p$ where $p$ denotes the degree of the $Y$ argument.) As usual in a double
complex, $d'^2 = d''^2 = 0$ and $d' d'' + d'' d' = 0$.

As in the previous section, the double complex $A$ yields a spectral sequence
with $E_2 = H' H''(A)$ and $E_∞ = G r(H^* (A))$, the associated graded object
arising from the filtration $F^p H^* (A)$. On the other hand, we can reverse the
roles of the horizontal index $p$ and the vertical index $q$ to obtain a second
spectral sequence starting with $H'' H'(A)$. The filtration in this case is
obtained by adding everything _on or above_ a given horizontal line at $q$. We
call these spectral sequences the first and second spectral sequences#idx(
  "first spectral sequence",
)#idx("second spectral sequence") of the complex. Both converge to the
cohomology of the associated single complex $H^* (A)$.

We shall calculate the $E_2$ terms which start these spectral sequences. In
particular, we shall show that the first spectral sequence starts with
$
  H^* (G slash H, H^* (H, M))
$
where $H^* (H, M)$ is viewed as a $G$-module and hence a $G slash H$-module as
above. Moreover, we shall show that the second spectral sequence
'collapses'#idx("collapse of a spectral sequence")#idx(
  "spectral sequence, collapse",
) in the sense that most of the $E_2$-terms are trivial allowing us to calculate
$H^* (A)$; it turns out to be $H^* (G, M)$. This is a common strategy for
spectral sequence calculations: use one of two spectral sequences for the same
object to identify it as the cohomology of something interesting and show the
other starts with an interesting $E_2$ term.

==== The first spectral sequence $H' H''(A)$.

We have
$
  H''(Hom_(G slash H) (Y, Hom_H (X, M)))
  = Hom_(G slash H) (Y, H^* (Hom_H (X, M)))
$
since $Y$ is $k(G slash H)$-projective and $Hom_(G slash H) (Y, -)$ is an exact
functor. Thus,
$
  E_2 = H' H''(A) = H^* (Hom_(G slash H) (Y, H^* (H, M)))
  = H^* (G slash H, H^* (H, M))
$
as claimed above.

==== The second spectral sequence $H'' H'(A)$.

We have
$
  H'(Hom_(G slash H) (Y, Hom_H (X, M)))
  = H^* (G slash H, Hom_H (X, M)).
$

#lemma[
  $H^p (G slash H, Hom_H (X, M)) = 0$ for $p > 0$.
] <lem:hom-h-cohomology>

#proof[
  Since each $X_q$ is $k G$-projective, hence a direct summand of a free
  $k G$-module, it suffices to prove the lemma for $X = k G$.

  Let $tilde(M)$ denote the underlying $k$-module for $M$ but with trivial
  $G$-action. We shall define an isomorphism of $k G$-modules
  $
    Hom_H (k G, M) ≅ Hom_H (k G, tilde(M))
  $
  where $G$ acts on the left hand side by $(g f)(x) = g f(g^(-1) x)$, but on the
  right hand side as on the _coinduced module_:#idx("coinduced module")
  $(g f')(x) = f'(x g)$.

  For $f in Hom(k G, M)$, define $f' in Hom(k G, tilde(M))$ by
  $f'(x) = x f(x^(-1))$. Clearly, $(f')' = f$. In addition, if
  $f in Hom_H (k G, M)$, then
  $
    f'(x h) = x h f(h^(-1) x^(-1)) = x f(x^(-1)) = f'(x).
  $
  Hence, $f'(h x) = f'(x x^(-1) h x) = f'(x)$ because $H$ is normal in $G$, and
  $f' in Hom_H (k G, tilde(M))$. Conversely, if $f' in Hom_H (k G, tilde(M))$,
  it is easy to see that $f = f'' in Hom_H (k G, M)$. Thus, we have an
  isomorphism $f ↔ f'$ of $k$-modules. To check that it is a $G$-isomorphism,
  note that
  $
    (g f)'(x) = x(g f)(x^(-1)) = x g f(g^(-1) x^(-1)) = f'(x g) = (g f')(x).
  $

  On the other hand, since $H$ acts trivially on $tilde(M)$, we have
  $
    Hom_H (k G, tilde(M)) ≅ Hom(k(G slash H), tilde(M))
  $
  so, by the Eckmann–Shapiro Lemma (Proposition~@prop:eckmann-shapiro),
  $
    H^p (G slash H, Hom_H (k G, M))
    & ≅ H^p (G slash H, Hom(k(G slash H), tilde(M))) \
    & ≅ H^p (1, tilde(M)) = 0
  $
  for $p > 0$.
]

It follows from the lemma that $H'(A)$ is concentrated on the line $p = 0$, and
on that line it is
$
  H^0 (G slash H, Hom_H (X, M)) = Hom_H (X, M)^(G slash H)
  = Hom_G (X, M).
$
Hence, $H'' H'(A) = H^* (Hom_G (X, M)) = H^* (G, M)$.

Since the $E_2$ term of the second spectral sequence is concentrated on one
line, it follows that $E_r = E_∞$ for $r >= 2$, and $E_∞$ is also concentrated
on the line $p = 0$. Hence the filtration of $H^n (A)$ has only one non-trivial
quotient and we conclude that $H^n (A) = H^n (G, M)$ for each $n$. (Warning:
Because of the switch between horizontal and vertical for the second spectral
sequence, we actually have $F^0 H^n = F^n H^n$ and $E_∞^(n,0) = F^n H^n$, with
the other $E_∞$ terms being 0.)

#exercise[
  Let $G$ be a group, let $M$ and $N$ be $ZZ G$-modules, and let $X -> ZZ$ and
  $P -> M$ be $ZZ G$-projective resolutions.

  + By considering the double complex $Hom_(ZZ G) (X, Hom_ZZ (P, N))$, construct
    a spectral sequence
    $
      H^* (G, Ext_ZZ^* (M, N)) ⟹ Ext_(ZZ G)^* (M, N).
    $
    (Hint: $P -> M$ is also a $ZZ$-free resolution.)
  + Using the fact that $Ext_ZZ^s (M, N) = 0$ for $s > 1$, show that the
    spectral sequence amounts to a long exact sequence
    #multline(
      $dots.c -> H^n (G, Hom(M, N)) -> Ext_(ZZ G)^n (M, N) ->$,
      $H^(n-1) (G, Ext(M, N)) -> H^(n+1) (G, Hom(M, N)) -> dots$,
    )
] <exc:ext-spectral>

==== Functorial dependence.

Let $H$ be a normal subgroup of $G$, and let $H'$ be a normal subgroup of $G'$.
Let $phi : G' -> G$ be a group homomorphism such that $phi(H') subset.eq H$.
Then, $phi$ induces a homomorphism $overline(phi) : G' slash H' -> G slash H$.
Finally, let $M$ be a $k G$-module, $M'$ a $k G'$-module, and $f : M -> M'$ a
homomorphism such that $g' f(m) = f(phi(g') m)$ for $g' in G'$, $m in M$.

Choose resolutions $X -> k$ and $Y -> k$ for $G$ and $G slash H$ as above.
Similarly, choose resolutions $X' -> k$ and $Y' -> k$ for $G'$ and
$G' slash H'$. Then there are chain maps $X' -> X$ and $Y' -> Y$ consistent with
the augmentations and the above group homomorphisms. Moreover, these maps are
unique up to chain homotopy. All these maps together induce a morphism of double
complexes
$
  Hom_(G slash H) (Y, Hom_H (X, M)) -> Hom_(G' slash H') (Y', Hom_(H') (X', M'))
$
and different choices of the chain maps yield _bihomotopic_ morphisms. (See
Cartan and Eilenberg (@bib:Cartan1956, IV.4) for a discussion of 'bihomotopy'.)
These maps in turn induce maps of the objects constructed in the two spectral
sequences. Thus, they induce well defined maps for all terms of both spectral
sequences for $r >= 2$. (For $E_1$ there is still the possibility of variation
by a chain homotopy.) Moreover, it is not hard to see that the induced maps at
the levels at which we have identified the terms are exactly the maps we would
expect. In particular, in the second spectral sequence, the map induced by the
isomorphisms
$
    H^* (G, M) & ≅ H^* (A) \
  H^* (G', M') & ≅ H^* (A')
$
is just the functorial map $(phi, f)^* : H^* (G, M) -> H^* (G', M')$. Similarly,
the map induced at the $E_2$ level of the first spectral sequence is the
functorial map
$
  (overline(phi), (phi', f)^*)^* : H^* (G slash H, H^* (H, M))
  -> H^* (G' slash H', H^* (H', M')).
$
Finally, all the relevant maps and identifications in the discussion of the
spectral sequences are completely natural with respect to change of groups and
modules, and all the obvious diagrams commute.

Note that it follows from the above analysis in the case $G = G'$, $H = H'$, and
$M = M'$ that the spectral sequence construction is independent of the choice of
resolutions $X -> k$ and $Y -> k$.

==== Edge homomorphisms

Consider the first spectral sequence of a double complex $A$. There are two
natural maps associated with the edges. For the horizontal edge,
$H''(A^(*,0)) = Ker d''^(*,0)$ is a subcomplex of $A$ with differential
identifiable as $d'$.

Thus, there is a morphism
$
  E_2^(*,0) = H'(H''(A^(*,0))) -> H^* (A).
$
On the other hand, $F^0 H^* (A) slash F^1 H^* (A) = E_∞^(0,*)$ is a _subgroup_
of $E_2^(0,*)$ since no non-trivial $d_r$ end in the vertical edge. It follows
that there is a natural map
$
  H^* (A) = F^0 H^* (A) -> E_2^(0,*).
$
These two maps are called the _edge homomorphisms._#idx("edge homomorphism") For
the other spectral sequence, the roles of horizontal and vertical are just
reversed.

#proposition[
  Let $H$ be a normal subgroup of $G$ and let $M$ be a $k G$-module. The
  horizontal edge homomorphism in the first spectral sequence
  $
    H^* (G slash H, M^H) = E_2^(*,0) -> H^* (A) = H^* (G, M)
  $
  is $inf_(G slash H -> G)$.#idx("inflation") The vertical edge homomorphism
  $
    H^* (G, M) = H^* (A) -> E_2^(0,*)
    = H^* (H, M)^(G slash H) subset.eq H^* (H, M)
  $
  is $res_(G -> H)$.#idx("restriction")
] <prop:edge-homomorphisms>

#proof[
  For the horizontal edge homomorphism, consider the relation between the
  triples $(G, H, M)$ and $(G slash H, 1, M^H)$ and look at the induced maps of
  spectral sequences. For the vertical edge homomorphism consider the induced
  map of spectral sequences for the triples $(H, H, M)$ and $(G, H, M)$. The
  details are left to the reader. Note, however, that the proofs require a bit
  more than 'general nonsense'. In particular, you have to show that for a
  triple of the form $(K, 1, N)$, the horizontal edge homomorphism is the
  identity. That requires some explicit discussion at the level of the
  resolutions $Y$ and $X$ which in that case are both $k K$-resolutions.
]

#exercise[
  Let $K$ be a group and $N$ a $K$-module. Show explicitly that the horizontal
  edge homomorphism for the triple $(K, 1, N)$
  $
    H^* (K slash 1, N^1) -> H^* (K, N)
  $
  is the identity.
] <exc:edge-identity>

#exercise[
  Let $G$ be a finite group and $N$ a normal Hall subgroup, i.e. assume $|N|$
  and $|G slash N|$ are relatively prime. Let $M$ be any $G$-module. Show that,
  for each $n > 0$, the sequence provided by the edge homomorphisms (inflation
  and restriction)
  $
    0 -> H^n (G slash N, M^N) -> H^n (G, M) -> H^n (N, M)^(G slash N) -> 0
  $
  is exact and splits. (Note that $G ≅ (G slash N) ⋉ N$ by the Schur–Zassenhaus
  Theorem.#idx("Schur–Zassenhaus Theorem"))
] <exc:hall-edge>

#corollary[
  Let $H$ be a normal subgroup of $G$ and let $M$ be a $k G$-module. Then there
  is an exact sequence
  #multline(
    $0 -> H^1 (G slash H, M^H) arrow.r.long^inf H^1 (G, M)
    arrow.r.long^res H^1 (H, M)^(G slash H)$,
    $arrow.r.long^(d_2^(0,1)) H^2 (G slash H, M^H)
    arrow.r.long^inf H^2 (G, M).$,
  )
] <cor:fundamental-sequence>

The fourth map $d_2^(0,1)$ is usually called _transgression._#idx(
  "transgression",
)

#proof[
  We have
  #multline(
    $0 -> H^1 (G slash H, M^H) ≅ E_2^(1,0) = E_∞^(1,0) = F^1 H^1 (G, M)
    -> H^1 (G, M)$,
    $-> H^1 (G, M) slash F^1 H^1 (G, M) = E_∞^(0,1) = Ker d_2^(0,1) -> 0$,
  )
  and
  #multline(
    $0 -> Ker d_2^(0,1) -> E_2^(0,1) ≅ H^1 (H, M)^(G slash H)$,
    $-> E_2^(2,0) ≅ H^2 (G slash H, M^H)$,
    $-> E_∞^(2,0) = F^2 H^2 (G, M) -> 0.$,
  )
]

The five-term exact sequence in the corollary is often called _the fundamental
exact sequence_.#idx("fundamental exact sequence") It is a basic tool in many
important applications of group cohomology. For example, part of it is used in
the proof of the Tate–Nakayama Theorem#idx("Tate–Nakayama Theorem") (Atiyah and
Wall @bib:Atiyah1967, Theorem 10) which plays a central role in the
cohomological formulation of class field theory.#idx("class field theory")
Because of its importance, it was discussed extensively in the early literature
where it was proved without benefit of spectral sequences. It may even be found
in a rudimentary but disguised form in the work of Schur#idx("Schur")
(@bib:Schur1904, Section 2, Theorem II).

We conclude this section with some applications of the fundamental sequence.

#theorem[
  Let $k$ be a field of characteristic $p$ and let $G$ and $H$ be $p$-groups.
  Suppose $phi : H -> G$ is a homomorphism of groups such that
  $phi^* : H^1 (G, k) -> H^1 (H, k)$ is an isomorphism and
  $phi^* : H^2 (G, k) -> H^2 (H, k)$ is a monomorphism. Then $phi$ is an
  isomorphism.
] <th:stallings>

#proof[
  Form a central series for $G$ as follows.#idx("Frattini series") As in
  Section~@sec:serre, let $G_2 = [G, G] G^p$ be the Frattini subgroup#idx(
    "Frattini subgroup",
  ) of $G$, i.e. the minimal normal subgroup of $G$ such that $G slash G_2$ is
  elementary abelian. Assume $G_n$ has been defined, and define $G_(n+1)$ to be
  the smallest normal subgroup of $G$ which is contained in $G_n$ and such that
  $G_n slash G_(n+1)$ is elementary abelian and is contained in the centre of
  $G slash G_(n+1)$. ($G_(n+1)$ is generated by all commutators $[g, h]$ where
  $g in G$, $h in G_n$ and all $h^p$ with $h in G_n$. As above, this is denoted
  symbolically by $G_(n+1) = [G, G_n] G_n^p$.) It is not hard to see from basic
  theorems about $p$-groups that this series terminates at the trivial group
  ${1}$ for some $n$. To prove the theorem, we shall show inductively that $phi$
  induces an isomorphism $H slash H_n ≅ G slash G_n$ for every $n$.

  For $n = 2$,
  $
    H^1 (G, k) = Hom(G, k) ≅ Hom(G slash G_2, k) = Hom_(FF_p) (G slash G_2, k)
  $
  (since $G slash G_2$ is an $FF_p$-vector space). However,
  $Hom_(FF_p) (X, k) = 0$ if and only if $X = 0$, so by the exactness of the
  functor $Hom_(FF_p)$, it follows that the kernel and cokernel of
  $H slash H_2 -> G slash G_2$ are trivial.

  Consider the commutative diagram of group extensions

  #extensions-square
  Since the LHS spectral sequence is functorial, it follows that we have a
  commutative diagram relating the five-term exact sequences resulting from the
  two spectral sequences. In addition, we have
  $
    H^1 (G_n, k)^G ≅ Hom(G_n, k)^G & ≅ Hom(G_n slash [G, G_n], k) \
    & ≅ Hom(G_n slash G_(n+1), k) = H^1 (G_n slash G_(n+1), k)
  $
  by the _construction_ of $G_(n+1)$, and similarly for $H$. Hence, we have the
  following commutative diagram

  #fundamental-square
  where we have omitted the coefficient module $k$. By induction, the first and
  fourth vertical arrows are isomorphisms. By hypothesis, the second is an
  isomorphism and the fifth is a monomorphism. Hence, by the five-lemma, the
  third arrow is an isomorphism. It follows that
  $H_n slash H_(n+1) ≅ G_n slash G_(n+1)$ since both these groups are elementary
  abelian.

  By considering the diagram

  #quotient-square
  it follows easily that $H slash H_(n+1) ≅ G slash G_(n+1)$ as claimed.
]

The above theorem is a modification of a theorem of Stallings#idx("Stallings")
(@bib:Stallings1965). Stallings considered the case $k = ZZ$ and his theorem
uses the lower central series of the group instead of the 'Frattini $p$-series'
we considered.

#corollary[
  If $G$ is a $p$-group and $inf : H^2 (G slash G_2, k) -> H^2 (G, k)$ is a
  monomorphism, then $G_2 = 1$, i.e. $G$ is elementary abelian.
] <cor:frattini-trivial>

#proof[
  The assertion follows immediately from the theorem by taking $G$ to be
  $G slash G_2$ and $H$ to be $G$, but it may also be proved directly quite
  easily using only a small part of the argument used to prove the theorem.
]

Note that the corollary may be considered the starting point for the argument in
the proof of Serre's Theorem.

A second application of the fundamental sequence concerns the relation between a
finite group and its Sylow subgroups. Let $G$ be finite and suppose $p$ is a
prime dividing $|G|$. Let $U$ be the subgroup of $G$ generated by all elements
of order relatively prime to $p$. It is clear that $U$ is normal and $G slash U$
is a $p$-group. Moreover, if $P$ is any $p$-Sylow subgroup of $G$, then
$P U = G$, since $U$ contains every $q$-Sylow subgroup of $G$ for $q != p$ so
$|P U| >= |G|$. Hence, $G slash U ≅ P slash P ∩ U$. In finite group theory, one
is interested in circumstances in which $P ∩ U = {1}$, i.e. $G slash U ≅ P$. It
is easy to see that this is equivalent to saying $G ≅ P ⋉ U$ for some normal
subgroup $U$. A finite group with this property is called _$p$-nilpotent._#idx(
  "p-nilpotent groups",
  display: [$p$-nilpotent groups],
  sort: "pnilpotent groups",
) Finite group theorists are interested in criteria for establishing
$p$-nilpotence, and one such theorem is due to Tate#idx("Tate") (@bib:Tate1964).

#theorem(title: [Tate])[
  Let $G$ be a finite group and $P$ a $p$-Sylow subgroup for some prime $p$. If
  $G slash G_2 ≅ P slash P_2$, then $G$ is $p$-nilpotent.
] <th:tate>

#proof[
  First note that $H^1 (G, FF_p) ≅ Hom(G slash G_2, FF_p)$ and
  $
    res_(G -> P) : H^n (G, FF_p) -> H^n (P, FF_p)
  $
  is a monomorphism in any case. Hence, the hypothesis is equivalent to
  restriction being an isomorphism in degree 1: Put $V = P ∩ U$ and consider the
  diagram of extensions

  #sylow-extensions
  This induces a commutative diagram of fundamental sequences (with all
  coefficients in $FF_p$)

  #sylow-fundamental
  which by the five-lemma tells us that $H^1 (U)^G -> H^1 (V)^P$ is an
  isomorphism. However, since $U$ is generated by elements prime to $p$, it is
  clear that $H^1 (U) = Hom(U, FF_p) = {0}$. Hence, $H^1 (V)^P = {0}$, and since
  $P$ is a $p$-group, that implies that $H^1 (V) = {0}$, whence $V = {1}$ as
  required.
]

== Multiplicative structure in the spectral sequence <sec:multiplicative>

#idx("spectral sequence, product in", at: <sec:multiplicative>)Let $G$ be a
group, $H$ a normal subgroup, and $M$ and $N$ $k G$-modules. Choose a
$k G$-projective resolution $X -> k$ and a $k(G slash H)$-projective resolution
$Y -> k$. Also, choose diagonal chain maps
$
  D_X & : X -> X ⊗ X \
  D_Y & : Y -> Y ⊗ Y
$
consistent with the diagonal homomorphisms of the groups. (We may even assume if
necessary that these maps are co-associative and have co-units by choosing our
resolutions properly.) Then $D_Y$ and $D_X$ induce a map
#multline(
  $Hom_(G slash H times G slash H) (Y ⊗ Y, Hom_(H times H) (X ⊗ X, M ⊗ N))$,
  $-> Hom_(G slash H) (Y, Hom_H (X, M ⊗ N)).$,
)
Moreover, we have an external product map
#multline(
  $Hom_(G slash H) (Y, Hom_H (X, M)) ⊗ Hom_(G slash H) (Y, Hom_H (X, N))$,
  $-> Hom_(G slash H times G slash H) (Y ⊗ Y, Hom_(H times H) (X ⊗ X, M ⊗ N))$,
)
defined in the obvious way _but involving a sign._#idx("sign convention") (This
map is even an isomorphism under often realizable assumptions on $X$ and $Y$,
for example if both are free and finitely generated over $k$.) Putting these
maps together, we obtain a pairing
#multline(
  $Hom_(G slash H) (Y, Hom_H (X, M)) ⊗ Hom_(G slash H) (Y, Hom_H (X, N))$,
  $-> Hom_(G slash H) (Y, Hom_H (X, M ⊗ N))$,
)
which provides a multiplicative structure on the relevant double complexes. Up
to chain homotopy this multiplicative structure is associative, bigraded
commutative, and has a unit. It is extremely tedious to do so, but one can
verify that this multiplicative structure induces a product structure for each
of the two spectral sequences discussed above. We have for each $r >= 2$, a
pairing
$
  E_r (M) ⊗ E_r (N) -> E_r (M ⊗ N)
$
such that each $d_r$ is a derivation, and the multiplicative structure at each
stage is just the cohomology of the multiplicative structure at the previous
stage. Thus, a multiplicative structure is induced on $E_∞$. Moreover, the
product structure is consistent with the filtrations induced on the total
cohomology of the double complexes in that $F^(p') ⊗ F^(p'') -> F^(p' + p'')$,
and the isomorphism $E_∞ ≅ G r(H^* (A))$ preserves the multiplicative structure.
In the case of the second spectral sequence, the induced map
$
  H^(n') (G, M) ⊗ H^(n'') (G, N) -> H^(n' + n'') (G, M ⊗ N)
$
is just the ordinary cup product. In the case of the first spectral sequence the
product is defined as follows. The cup product
$H^(q') (H, M) ⊗ H^(q'') (H, N) -> H^(q' + q'') (H, M ⊗ N)$ is a pairing of
$G slash H$-modules, so it induces the ordinary cup product for $G slash H$
cohomology
#multline(
  $H^(p') (G slash H, H^(q') (H, M)) ⊗ H^(p'') (G slash H, H^(q'') (H, N))$,
  $-> H^(p' + p'') (G slash H, H^(q' + q'') (H, M ⊗ N)).$,
)
The product for the $E_2$ term of the first spectral sequence is obtained by
multiplying this ordinary cup product by the sign
$
  (-1)^(q' p'').
$
Suppose next that $L$, $M$, and $N$ are $k G$-modules, and we have a
$k G$-homomorphism $M ⊗ N -> L$. Then we may compose with the induced map to end
up with products in the spectral structures associated with $L$. Suppose now
that $H$ is a normal subgroup of $G$, and $M$ is a $G$-module on which $H$ acts
_trivially_. Without loss of generality, we may take $k = ZZ$. Consider the
pairing
$
  H slash H' ⊗ Hom(H slash H', M) -> M
$
obtained by evaluating homomorphisms on elements. It is easy to check that it is
a $G$-homomorphism. Thus, it induces a pairing of spectral sequences as above.
Consider first the pairing
$
  E_2^(0,1) (H slash H') ⊗ E_2^(0,0) (Hom) -> E_2^(0,1) (M)
$
or after suitable translation
$
  Hom_G (H slash H', H slash H') ⊗ Hom_G (H slash H', M)
  -> Hom_G (H slash H', M).
$
Since this must be just the ordinary cup product, it is not hard to check that
it is just composition of functions. In particular if
$iota in Hom_G (H slash H', H slash H')$ is the identity, we have
$
  iota alpha = alpha wide "for any" alpha in Hom_G (H slash H', M).
$
Thus $d_2 (alpha) = (d_2 iota) alpha - iota d_2 alpha = d_2 iota alpha$. (Note
that the two $alpha$'s are in different places in the spectral sequence!) Thus,
to compute $d_2^(0,1)$ in this case, it suffices to calculate $d_2 iota$. This
can be done by a rather tedious explicit calculation using the bar resolution,
and it turns out that
$
  d_2 iota = -epsilon
$
where $epsilon in H^2 (G slash H, H slash H')$ is the class of the group
extension
$
  1 -> H slash H' -> G slash H' -> G slash H -> 1.
$
Except for the explicit calculation (which we leave to the student), we have
proved the following theorem.

#theorem(title: [Hochschild–Serre])[
  Let $H$ be a normal subgroup of $G$ and let $M$ be a $G$-module on which $H$
  acts trivially.#idx("Hochschild–Serre") Use the notation discussed above. Then
  for $alpha in H^1 (H, M)^G = Hom_G (H slash H', M)$, we have
  $d_2 alpha = -epsilon alpha$.
] <th:hochschild-serre>

The identification of $d_2^(0,1)$ illustrates one of the drawbacks of the
approach to group cohomology when developed purely in terms of homological
algebra. The best way to understand the assertion $d_2 iota = -epsilon$ is to
prove it in the case of a _universal example._ Unfortunately, the universal
example for this computation is a fibre space with base the Eilenberg–Mac Lane
space#idx("Eilenberg–Mac Lane space") $K(A, 2)$ and fibre $K(A, 1)$. The fibre
may be dealt with by the algebraic theory, but the base and total space require
use of a wider category such as the category of topological spaces.

Charlap and Vasquez#idx("Charlap–Vasquez") (@bib:Charlap1966, @bib:Charlap1969)
have extended the above analysis to calculate $d_2$ in principle in many
interesting cases. (See Evens and Friedlander (@bib:Evens1982, Chapter III) for
an application of their analysis.) It is useful to note that in some important
cases, $d_2$ need not vanish even for a semi-direct product. (See the example
below.)

#exercise[
  Let $G = K ⋉ H$ and $M$ a $G$-module on which $H$ acts trivially. Show that in
  the spectral sequence of the extension $H -> G -> K$, we have $d_2^(*,1) = 0$.
  (See also Proposition~@prop:semi-direct-splitting below.)
] <exc:semi-direct-d2>

The most important use we shall make of the multiplicative structure will be the
case that $R$ is a ring on which $G$ acts as a group of ring automorphisms; then
each $E_r (R)$ is a ring, $d_r$ is a derivation (with respect to _total_
degree), etc. Similarly, if $R$ is such a ring, and if $M$ is a left
$k G$-module which is also an $R$-module for which the structure morphism
$R ⊗ M -> M$ is a $G$-homomorphism, then each $E_r (M)$ is a left
$E_r (R)$-module, each $d_r$ on $E_r (M)$ is a derivation in the extended sense,
etc.

#proposition[
  Let $G ≅ H ⋊ K$ and suppose $M$ is a $G$-module on which $H$ acts trivially.
  Then $inf : H^* (G slash H, M) -> H^* (G, M)$ is a monomorphism onto a direct
  summand, and all differentials into the horizontal edge of the LHS spectral
  sequence for $M$ vanish.
] <prop:semi-direct-splitting>

#proof[
  We may identify $K$ with $G slash H$, and we have morphisms $pi : G -> K$ and
  $iota : K -> G$ such that $pi iota = Id_K$. With the assumption $M^H = M$,
  these morphisms are consistent with $Id : M -> M$. The asserted splitting
  follows functorially. In particular, it follows that the edge homomorphism
  $H^* (G slash H, M) ≅ E_2^(*,0) -> E_∞^(*,0) subset.eq H^* (G, M)$ is a
  monomorphism so $E_2^(*,0) = E_r^(*,0) = E_∞^(*,0)$ for $r >= 2$. Since
  $E_(r+1)^(*,0) = E_r^(*,0) slash Im d_r^(*,r-1)$, it follows that
  $d_r^(*,r-1) = 0$.
]

#unnumbered-example[
  Let $p$ be an odd prime, and let
  $
    G = G p⟨a, b mid(|) a^(p^2) = 1, b^p = 1, b a b^(-1) = a^(1+p)⟩.
  $
  Let $H$ be the cyclic subgroup of order $p^2$ generated by $a$, and let $K$ be
  the cyclic subgroup of order $p$ generated by $b$. Then
  $
    G ≅ H ⋊ K
  $
  is of order $p^3$.

  Let $k$ be a field of characteristic $p$. Note that $K = G slash H$ acts
  trivially on $H^q (H, k) ≅ k$ because that is the only way that a $p$-group
  can act on $k$.

  From the universal coefficient theorem (Section~@sec:universal-coefficients),
  it follows that
  $
    E_2 ≅ H^* (K, H^* (H, k)) ≅ H^* (K, k) ⊗ H^* (H, k).
  $
  However, we know the structure of the cohomology ring of a cyclic group of odd
  order with coefficients in $k$:
  $
    H^* (K, k) & = k[beta_1, beta_2 mid(|) beta_1^2 = 0, deg beta_1 = 1,
                   deg beta_2 = 2] \
    H^* (H, k) & = k[alpha_1, alpha_2 mid(|) alpha_1^2 = 0, deg alpha_1 = 1,
                   deg alpha_2 = 2].
  $
  It follows that
  $
    E_2 = k[beta_1, beta_2, alpha_1, alpha_2]
  $
  where $alpha_i in E_2^(0,i)$, $beta_i in E_2^(i,0)$, $i = 1, 2$, satisfy the
  above relations, and they commute in pairs except for the relation
  $
    alpha_1 beta_1 + beta_1 alpha_1 = 0.
  $

  Because of the splitting, $d_2^(0,1) alpha_1 = 0$. If $d_2^(0,2) alpha_2 = 0$
  also, it follows that $d_2 = 0$ in general since it vanishes on a set of
  generators for the ring $E_2$. However, in that case the same would be true
  for every $E_r$ by virtue of the position of the generators, so we would have
  $E_2 = E_∞$. It would follow that
  $
    dim H^2 (G, k) = 1 + 1 + 1 = 3.
  $
  However, that conclusion is not correct (see below); hence we must have
  $
    d_2^(0,2) alpha_2 = c beta_2 alpha_1
  $
  for some $c != 0 in k$. From this we can calculate $d_2$ on any element, and
  thus determine $E_3$. Since $d_2$ is a derivation,
  $d_2 (alpha_2)^p = p (alpha_2)^(p-1) d_2 alpha_2 = 0$. Thus,
  $
    E_3 = k[beta_1, beta_2, alpha_1, alpha_1 alpha_2, dots,
      alpha_1 alpha_2^(p-1), alpha_2^p].
  $
  Many products in this ring are zero either because of the previous relations
  or because they end up at zeros in the diagram. Since any differential into
  the horizontal edge is trivial, it follows by virtue of the position of the
  generators that $E_3 = E_∞$. Thus, we have
  $
    E_∞ = k[beta_1, beta_2, zeta_1, zeta_3, dots, zeta_(2p-1), zeta_(2p)]
  $
  where $beta_i$ is at position $(i, 0)$ and $zeta_j$ is at position $(0, j)$.
  Moreover,
  $
         beta_1^2 & = 0 \
    zeta_i zeta_j & = 0 wide "for" i, j "odd" \
    beta_2 zeta_j & = 0 wide "for" j = 1, dots, 2p - 3 \
    beta_1 zeta_j & = -zeta_j beta_1 wide "for" j = 1, dots, 2p - 1,
  $
  and all other generators commute.

  To complete the argument, we must show that $dim H^2 (G, k) < 3$. The easiest
  way to do this is to calculate $H^2 (G, ZZ)$ by means of the LHS spectral
  sequence. In this case, $H^1 (H, ZZ) = H^3 (H, ZZ) = 0$, and $K$ does _not_
  act trivially on $H^2 (H, ZZ) ≅ hat(H) ≅ ZZ slash p^2 ZZ$. In fact, if $alpha$
  generates $hat(H)$, then $b alpha = (1 - p) alpha$. It is easy to check that
  $hat(H)^K = p ZZ alpha$, and similarly for each of the other subgroups of
  $hat(H) = ZZ alpha$ needed to calculate the cohomology of $K$ with
  coefficients in $hat(H)$. It follows that $H^r (K, H^2 (H, ZZ))$ is cyclic of
  order $p$ for $r = 0$ and trivial for $r > 0$. Thus, $|H^2 (G, ZZ)| = p^2$,
  and, since $H^2 (K, ZZ)$ splits off, it follows that
  $H^2 (G, ZZ) ≅ ZZ slash p ZZ ⊕ ZZ slash p ZZ$. Since $H^3 (K, ZZ) = 0$, it
  follows that all factors in the filtration for $H^3 (G, ZZ)$ are trivial, so
  $H^3 (G, ZZ) = 0$. Using the universal coefficient theorem or the short exact
  sequence
  $
    0 -> ZZ ->^p ZZ -> ZZ slash p ZZ -> 0
  $
  gives the desired result for $H^2 (G, FF_p)$ and hence for any field of
  characteristic $p$.

  In general, $E_∞$ only characterizes $H^* (G, k)$ modulo the filtration, and
  working out the latter from the former can be highly non-trivial. In this
  case, it is possible to show that $E_∞ ≅ H^* (G, k)$ _as rings._ We present an
  outline of the argument with many details (which the reader should check)
  suppressed. Choose elements $tilde(zeta)_(2j-1) in H^(2j-1) (G, k)$,
  $j = 1, 2, dots, p$, such that
  $res_(G -> H) tilde(zeta)_(2j-1) = alpha_1 alpha_2^(j-1)$ and
  $res_(G -> K) tilde(zeta)_(2j-1) = 0$. Then $tilde(zeta)_i$ represents
  $zeta_i in E_3^(0,i)$, and moreover it is uniquely determined by the specified
  conditions. (In those degrees, there are only two non-trivial quotients in the
  filtration and the lowest one splits off.) In addition, let
  $tilde(zeta)_(2p) = N_(H -> G) (alpha_2)$ and put
  $tilde(zeta)_(2j-1) = tilde(zeta)_(2p) tilde(zeta)_(2j-2p-1)$ for $j > p$.
  Since $res_(G -> H) tilde(zeta)_(2p) = alpha_2^p$, it follows that
  $tilde(zeta)_i$ represents $zeta_i$ for $i >= 2p$. Finally, using the
  splitting, identify $beta_1$ and $beta_2$ with elements of $H^1 (G, k)$ and
  $H^2 (G, k)$ respectively.

  Modulo the filtration, we have
  $
    tilde(zeta)_i tilde(zeta)_j = 0 wide "for" i, j "odd".
  $
  We claim that this is an exact equality in $H^* (G, k)$. To see this, consider
  the automorphism $phi : G -> G$ defined by $phi(a) = a^r$, $phi(b) = b$, where
  $r$ is a primitive root modulo $p$. It is possible to check that at the level
  of cohomology
  $
                phi^* (beta_i) & = beta_i \
    phi^* (tilde(zeta)_(2j-1)) & = r^j tilde(zeta)_(2j-1) \
      phi^* (tilde(zeta)_(2p)) & = r tilde(zeta)_(2p).
  $
  At worst, we can have (by virtue of positions in $E_∞$)
  $
    tilde(zeta)_(2i-1) tilde(zeta)_(2j-1)
    & = c beta_1 tilde(zeta)_(2(i+j-1)-1) quad "for" quad i + j <= p + 1 \
    & = c beta_1 tilde(zeta)_(2(i+j-1)-1) + d beta_2^(i+j-p-1) tilde(zeta)_(2p)
    + e beta_1 beta_2^(i+j-p-1) tilde(zeta)_(2p-1) \
    & wide wide wide quad "for" quad p + 1 < i + j <= 2p - 1.
  $
  With the exception of the case $i + j = 2p - 1$ (i.e. $i = p$, $j = p - 1$),
  it is easy to check that the only values of the constants consistent with the
  action of $phi^*$ are 0. <passage:metacyclic-weight-argument>
  For the remaining case, the same argument shows that $c = 0$, multiplying by
  $tilde(zeta)_(2p-1)$ shows that $d = 0$, and multiplying by $beta_2$ shows
  that $e = 0$. It follows that $tilde(zeta)_i tilde(zeta)_j = 0$ for
  $1 <= i, j <= 2p - 1$. All the other relations are much easier to check using
  position arguments and noting the splitting off of the horizontal edge.

  See Diethelm#idx("Diethelm") (@bib:Diethelm1985) and Huebschmann#idx(
    "Huebschmann",
  ) (@bib:Huebschmann1989) for discussion of this and related examples.
]

#exercise[
  + Fill in the details in the above determination of the ring structure of
    $H^* (G, k)$. In particular, verify the contentions about $phi^*$. Hint: It
    suffices to determine the effect of $phi$ on $H^* (H, k)$.
  + Repeat the above analysis to determine $E_∞$ for trivial coefficient module
    $ZZ$. (See Wall (@bib:Wall1961).)
  + Show that the ring structure for $H^* (G, ZZ)$ is the same as that for $E_∞$
    in this case. Hint: Show that $cor_(H -> G) (alpha^i)$ generates
    $Ker{res : H^(2i) (G, ZZ) -> H^(2i) (K, ZZ)}$ for $i = 1, dots, p - 1$. Make
    use of the relation
    $xi cor_(H -> G) (gamma) = cor_(H -> G) (res_(G -> H) (xi) gamma)$.
] <exc:metacyclic-ring>

#exercise[
  Let $G = K ⋉ H$ with $|K|$ and $|H|$ relatively prime. Let $k$ be a
  commutative ring with $G$ acting trivially.

  + Show that $H^* (G, k)$ is the direct product in the category of supplemented
    $k$-algebras of $H^* (K, k)$ and $H^* (H, k)^K$. Hint: The effect of taking
    the product in the category of supplemented $k$-algebras instead of the
    category of rings is to replace $k times k$ by $k$ in degree 0. See
    Exercise~@exc:hall-edge.
  + (Alperin–Atiyah#idx("Alperin")#idx("Atiyah")) Let $K = ⟨a⟩ times ⟨b⟩$ where
    $a$ is of order 4 and $b$ is of order 2, and let $H = ⟨x⟩$ be cyclic of
    order 3. Define two homomorphisms of $K$ into $Aut(H)$, one with kernel
    $⟨a⟩$ and one with kernel $⟨a^2⟩ times ⟨b⟩$. Let $G_1$ and $G_2$ be the
    resulting semi-direct products. Show that $H^* (G_1, ZZ) ≅ H^* (G_2, ZZ)$ as
    rings but $G_1 ≇ G_2$. (If the isomorphism between the integral cohomology
    rings is induced by a group homomorphism $phi$, then $phi$ must be a group
    isomorphism. See Evens (@bib:Evens1961), where this result is stated without
    proof, and Jackowski#idx("Jackowski") (@bib:Jackowski1978) or Benson and
    Evens (@bib:Benson1990), where it is proved.)
] <exc:alperin-atiyah>

== Finiteness theorems <sec:finiteness>

Recall that if $A$ is a (possibly non-commutative) ring, a left module $L$ over
$A$ is called _noetherian_#idx("noetherian module") if the ascending chain
condition applies to submodules of $L$. If so, then every submodule of $L$ as
well as every quotient module is finitely generated. If $A$ is a graded ring,
and $L$ is a graded module with no non-trivial elements of negative degree, then
it is not hard to see that it does not make any difference whether we look at
all submodules or only graded submodules. (See, for example, the proof of
Lemma~@lem:graded-noetherian.) The rings we shall be interested in are either
commutative or _commutative graded_#idx("commutative graded ring") (with graded
modules), in which case it is not really necessary to distinguish between left
and right modules. A commutative ring or commutative graded ring is noetherian
if it is noetherian as a module over itself. If a commutative graded ring $A$
with no non-trivial elements of negative degree is noetherian, then the ideal of
elements of positive degree is finitely generated, and it is easy to see that
$A$ is finitely generated as a ring over $A^0$. A straightforward generalization
of the _Hilbert Basis Theorem_#idx("Hilbert Basis Theorem") asserts that if $A$
is a commutative ring, and $M$ is a noetherian module over $A$, then
$A[X] ⊗_A M$ is a noetherian module over $A[X]$. (See for example Atiyah and
Macdonald (@bib:Atiyah1969, Chapter 7, Theorem 7.5 and Exercise 10).)

#theorem[
  Let $G$ be a finite group, $k$ a commutative ring on which $G$ acts trivially,
  and $M$ a $k G$-module. If $M$ is noetherian as a $k$-module, then
  $H^* (G, M)$ is noetherian over $H^* (G, k)$.
] <th:noetherian>

#proof(closed: false)[
  Let $H^(e v) (G, k)$#idx(
    "H^ev(G,k)",
    display: [$H^(e v) (G, k)$],
    sort: "hevgk",
  )#sidx($H^(e v) (G, k)$, "H^ev(G,k)", sort: "014") denote the subring of
  $H^* (G, k)$ of elements of _even_ degree. $H^(e v) (G, k)$ is a commutative
  ring, and this will simplify some of the arguments. We shall in fact prove the
  slightly stronger assertion that $H^* (G, M)$ is noetherian over
  $H^(e v) (G, k)$.

  ==== Reduction to the case of a $p$-group.

  Let $H^+ (G, M)$#idx(
    "H^+(G,M)",
    display: [$H^+ (G, M)$],
    sort: "hgm",
  )#sidx($H^+ (G, M)$, "H^+(G,M)", sort: "011") denote the submodule of
  $H^* (G, M)$ of elements of positive degree. We have
  $H^* (G, M) slash H^+ (G, M) ≅ M^G$ where the action of $H^(e v) (G, k)$ on
  $M^G$ factors through $H^(e v) (G, k) -> k$. Since $M$ is noetherian over $k$,
  so is $M^G$. Hence, it suffices to show that $H^+ (G, M)$ is noetherian.
  $H^+ (G, M)$ breaks up as a finite direct sum of its $p$-primary components
  $H^+ (G, M; p)$ for $p divides |G|$. It is not hard to see that each
  $H^+ (G, M; p)$ is an $H^(e v) (G, k)$-submodule of $H^+ (G, M)$, so it
  suffices to show that each $H^+ (G, M; p)$ is noetherian. Let $P$ be a
  $p$-Sylow subgroup of $G$. By corestriction theory
  (Proposition~@prop:hall-splitting), if we put
  $
    r(k) = Im{res : H^(e v) (G, k) -> H^(e v) (P, k)}
  $
  and
  $
    t(k) = ⨁_(n "even", n > 0) Ker{cor : H^n (P, k) -> H^n (G, k)}
  $
  then
  $
    H^(e v) (P, k) = r(k) ⊕ t(k).
  $
  (For elements of degree 0, this uses the fact that since $G$ acts trivially on
  $k$, $res : H^0 (G, k) = k -> H^0 (P, k) = k$ is the identity isomorphism.)
  Similarly,
  $
    H^+ (P, M) = R^+ (M) ⊕ T(M)
  $
  where
  $
    R^+ (M) & = ⨁_(n > 0) Im{res : H^n (G, M) -> H^n (P, M)} \
       T(M) & = ⨁_(n > 0) Ker{cor : H^n (P, M) -> H^n (G, M)}.
  $
  Clearly, it suffices to show that $R^+ (M) ≅ H^+ (G, M; p)$ is noetherian over
  $r(k)$. We use the following lemma which follows easily from the formal
  properties of restriction and corestriction.

  #lemma[
    $r(k)$ is a subring of $H^(e v) (P, k)$, and
    $
      r(k) R^+ (M) subset.eq R^+ (M), quad t(k) R^+ (M) subset.eq T(M).
    $
  ] <lem:r-subring>

  #proof(closed: false)[]

  #exercise(closed: true)[
    Prove the lemma. Hint: Use the fact that restriction preserves cup products
    and $cor(alpha res beta) = cor(alpha) beta$.
  ] <exc:r-subring>

  Suppose that the theorem has been proved for $p$-groups so that we may assume
  $H^+ (P, M)$ is noetherian over $H^(e v) (P, k)$. Let
  $
    J_1 subset.eq J_2 subset.eq dots.c subset.eq J_n subset.eq dots
  $
  be an ascending chain of $r(k)$-submodules of $R^+ (M)$. Then
  $
    H^(e v) (P, k) J_n = (r(k) ⊕ t(k)) J_n = r(k) J_n ⊕ t(k) J_n
    = J_n ⊕ t(k) J_n
  $
  is the $n$th term of an ascending chain of $H^(e v) (P, k)$-submodules of
  $H^+ (P, M)$ which we may assume stops. Since $J_n subset.eq R^+ (M)$,
  $t(k) J_n subset.eq T(M)$, and $R^+ (M) ∩ T(M) = 0$, it follows that the
  original sequence $J_n$ stops as required.

  ==== $G$ is a $p$-group

  We proceed by induction on the order of $G$. The theorem is clearly true if
  $|G| = 1$.

  Let $Z$ be a non-trivial cyclic subgroup of $G$ contained in its centre. We
  consider the LHS spectral sequence#idx("LHS spectral sequence")
  $
    H^* (G slash Z, H^* (Z, M)) => H^* (G, M)
  $
  as a module over the LHS spectral sequence
  $
    H^* (G slash Z, H^* (Z, k)) => H^* (G, k).
  $
  Since $Z$ is central, $G slash Z$ acts trivially on $H^* (Z, k)$. We know
  $H^(e v) (Z, k) = k[chi]$ where $deg chi = 2$ and we may identify $chi$ as an
  element of
  $
    E_2^(0,2) (k) = H^0 (G slash Z, H^2 (Z, k)) = H^2 (Z, k) = k chi.
  $
  Since $G$ acts trivially on $chi$, Theorem~@th:norm-properties (N4) tells us
  that $chi^((G:Z)) = res_(G -> Z) (N_(Z -> G) (chi))$ so
  $zeta = chi^((G:Z)) in E_∞^(0,e v) (k)$. (In
  Proposition~@prop:edge-homomorphisms we identified $E_∞^(0,*)$ with the image
  of the restriction in $E_2^(0,*) = H^* (Z, M)^G$.) In particular,
  $d_r (zeta) = 0$ for $r > 0$. Note that this statement makes sense since, on
  the vertical edge, $E_∞^(0,*)$ is actually a subset of $E_2^(0,*)$.

  Let $S = H^(e v) (G slash Z, k) = E_2^(e v,0)$. We consider the subring
  $R = S[zeta]$ of $E_2 (k)$. Since $d_2$ vanishes on the horizontal edge, it
  follows that $d_2 (R) = 0$ so $R$ projects onto a subring of
  $E_3 (k) = H(E_2 (k), d_2)$. By a similar argument, $R$ projects onto a
  subring of $E_r (k)$ for every $r$ including $r = ∞$. It follows that we may
  consider $E_r (M)$ as a module over $R$ for every $r$ including $r = ∞$.

  #lemma[
    $E_2 (M)$ is a noetherian module over $R$.
  ] <lem:e2-noetherian>

  #proof[
    For $s > 0$, multiplication by $chi in H^2 (Z, k)$ is an isomorphism
    $
      m_chi : H^s (Z, M) -> H^(s+2) (Z, M).
    $
    Consider the cup product
    $
      H^0 (G slash Z, H^2 (Z, k)) ⊗ H^r (G slash Z, H^s (Z, M))
      -> H^r (G slash Z, H^(s+2) (Z, M))
    $
    in the $E_2$ term of the spectral sequence. On the left,
    $
      chi in H^0 (G slash Z, H^2 (Z, k)) = H^2 (Z, k),
    $
    and it is not hard to see that multiplication by $chi$ in the $E_2$ term is
    just the induced map
    $
      m_chi^* : H^r (G slash Z, H^s (Z, M)) -> H^r (G slash Z, H^(s+2) (Z, M))
    $
    so that multiplication by $chi$ is also an isomorphism on $E_2^(r,s)$ for
    $s > 0$. Hence the corresponding assertion also holds for multiplication by
    $zeta$ except that the vertical degree is raised by $2(G : Z)$. Let
    $
      L = ⨁_(0 < s <= 2(G:Z)) E_2^(*,s) (M).
    $

    Thus,
    $
      E_2^(*,+) (M) = ⨁_(j >= 0) zeta^j L
    $
    which may be rewritten
    $
      E_2^(*,+) (M) ≅ S[X] ⊗_S L
    $
    where the action of $zeta$ on the left corresponds to the action of $X$ on
    the right. However, each $H^s (Z, M)$ is a subquotient of $M$, so it is
    noetherian over $k$. Hence, by induction each $H^* (G slash Z, H^s (Z, M))$
    is noetherian over $S = H^(e v) (G slash Z, k)$. Thus, $L$ is noetherian
    over $S$, so by the Hilbert Basis Theorem, $S[X] ⊗_S L$ is noetherian over
    $S[X]$. From the above remarks, it follows that $E_2^(*,+) (M)$ is
    noetherian over $R = S[zeta]$ (which is an epimorphic image of $S[X]$).
    Since
    $
      E_2 (M) slash E_2^(*,+) (M) ≅ E_2^(*,0) (M) ≅ H^* (G slash Z, M^Z)
    $
    with $S[zeta]$ acting through the projection, $S[zeta] -> S$ defined by
    sending $zeta$ to 0, it follows that $E_2 (M)$ is noetherian over $R$ as
    claimed.
  ]

  #lemma[
    The spectral sequence for $M$ stops, i.e. $E_r (M) = E_∞ (M)$ for some
    $r < ∞$.
  ] <lem:spectral-stops>

  #proof[
    Consider the 'pull back' $B_r$ in $E_2 (M)$ of $d_r (E_r (M))$. This is
    defined as follows. Each element of $E_2 (M)$ on which $d_2$ vanishes
    determines an element of $E_3 (M)$. Suppose that $d_3$ vanishes on that
    element so that it in turn determines an element of $E_4 (M)$. Continue
    placing restrictions in this way until you determine an element of
    $E_r (M)$, and suppose that element is in the image of $d_r$. The set of
    such elements in $E_2 (M)$ is $B_r$. It is not hard to see that $B_r$ is an
    $R$-submodule since $d_j$ is a derivation for $2 <= j <= r$ and the image in
    each $E_j (k)$ of $R$ consists of universal cycles. Also, it is not hard to
    see that $B_r subset.eq B_(r+1)$ so that the $B_r$ form an ascending chain
    of $R$-submodules which must stabilize, say for $r >= r_0$. It follows from
    this that $d_r = 0$ for $r > r_0$, and $E_r (M) = E_∞$ for $r > r_0$.
  ]

  We are now ready to complete the proof of Theorem~@th:noetherian.

  Each $E_r (M)$ is a submodule of a quotient module of $E_(r-1) (M)$ so it
  follows by Lemma~@lem:e2-noetherian and induction on $r$ that all the
  $E_r (M)$ are noetherian over $R$. Hence, by Lemma~@lem:spectral-stops,
  $E_∞ (M)$ is noetherian over $R$. Since $R$ acts on
  $E_∞ (M) = G r(H^* (G, M))$ through its homomorphic image in
  $G r(H^(e v) (G, k)) = E_∞^(e v) (k)$ (the subring of elements of even _total_
  degree), it follows that $G r(H^* (G, M))$ is noetherian over
  $G r(H^(e v) (G, k))$. The theorem now follows from the following lemma.
]

#lemma[
  Let $A$ be a filtered graded ring,#idx("filtered ring") i.e. suppose
  $
    A = F^0 A supset.eq F^1 A supset.eq dots.c supset.eq F^n A supset.eq dots
  $
  where $F^p A F^q A subset.eq F^(p+q) A$, and
  $
    F^p A = ⨁_n F^p A ∩ A^n.
  $
  Let $N$ be a filtered $A$-module, i.e. suppose
  $
    N = F^0 N supset.eq F^1 N supset.eq dots supset.eq F^n N supset.eq dots
  $
  where $F^p A F^q N subset.eq F^(p+q) N$, and
  $
    F^p N = ⨁_n F^p N ∩ N^n.
  $
  Suppose that $N^n = 0$ for $n < 0$, and for each $n$,
  $F^p N^n = F^p N ∩ N^n = 0$ for $p$ sufficiently large (but possibly depending
  on $n$). If $G r(N)$ is noetherian over $G r(A)$, then $N$ is noetherian over
  $A$.
] <lem:graded-noetherian>

#proof[
  This is basically a standard result in commutative algebra. (See for example,
  Bourbaki (@bib:Bourbaki1972, Chapter III, Section 2.9, Corollary 1).) We
  include the proof for completeness.

  We want to show that the ascending chain condition (ACC) holds for submodules
  of $N$. First reduce to the case of _homogeneous_ submodules as follows. If
  $L$ is a submodule of $N$, let $tilde(L) = ⊕ L^n$ where $L^n$ consists of 0
  and all elements in $N^n$ which are _highest degree components_ of elements in
  $L$. It is not hard to see that $tilde(L)$ is a homogeneous submodule of $N$.
  Also, it is not hard to see that if $L' subset.eq L''$ and
  $tilde(L)' = tilde(L)''$, then $L' = L''$. That is enough to establish the
  reduction. For homogeneous submodules, the proof reduces similarly to showing
  that if $L' subset.eq L''$ and $G r(L') = G r(L'')$, then $L' = L''$. This
  follows easily by showing inductively that
  $L' slash F^p L' = L'' slash F^p L''$ for each $p$, and then noting that, in
  any homogeneous component, $F^p L'^n = 0$ for $p$ sufficiently large. Also,
  one must use the fact that if $L$ is homogeneous, then
  $F^p L = F^p N ∩ L = ⊕ F^p N^n ∩ L = ⊕ F^p L^n$.
]

==== Notes.

Heretofore, we have envisioned a base ring over which everything is defined.
Thus, we would form resolutions, use the Künneth Theorems over $k$, etc., all
over this base ring. The ring $k$ in the statement of the theorem need not
actually be this base ring; it could be an algebra over it. In fact, the theorem
is even true if $k$ is not necessarily commutative but $G$ acts trivially, or if
$G$ acts non-trivially and $k$ is a finitely generated algebra over a
commutative noetherian base ring on which $G$ does act trivially. An interesting
example of the latter would be a cohomology ring of a group on which $G$ acts.
(See Evens (@bib:Evens1961) for details.)

Lemma~@lem:spectral-stops showed that the LHS spectral sequence stops for a
central extension with cyclic kernel. It is in fact true---subject to reasonable
finiteness assumptions on the module---that the LHS spectral sequence for a
finite group always stops. (See Evens (@bib:Evens1975).)

#corollary(title: [Venkov–Evens])[
  Let $G$ be a finite group and let $k$ be a noetherian ring on which $G$ acts
  trivially. Then $H^* (G, k)$ is a finitely generated $k$-algebra.
] <cor:venkov-evens>

#proof[
  $H^* (G, k)$ is a noetherian ring so $H^+ (G, k)$ is a finitely generated
  ideal. By the usual argument, a set of ideal generators is also a set of
  generators for $H^* (G, k)$ as an algebra over $k$.
]

The corollary was published by Venkov#idx("Venkov") (@bib:Venkov1959) for
$k = ZZ$ or $FF_p$. His proof---which is quite simple---depends on imbedding the
group $G$ in a unitary group $U(n)$, and then using basic facts about the
cohomology of the classifying space#idx("classifying space") $B U(n)$. The more
general result stated in the theorem was discovered independently but appeared
somewhat later in Evens (@bib:Evens1961). It is possible by using sheaf theory
to derive the generalization to modules by Venkov's geometric method, but we do
not know of such a proof in the literature.

#corollary[
  Let $G$ be a finite group, $H$ a subgroup, $k$ a ring on which $G$ acts
  trivially, and $M$ a $k H$-module which is noetherian over $k$. Then
  $res : H^(e v) (G, k) -> H^(e v) (H, k)$ induces an action of $H^(e v) (G, k)$
  on $H^* (H, M)$ under which the latter is a noetherian module. In particular,
  if $k$ is a noetherian ring, then $H^* (H, k)$ is a finitely generated
  $H^(e v) (G, k)$-module.
] <cor:noetherian-module>

#proof[
  By the Eckmann–Shapiro Lemma (Proposition~@prop:eckmann-shapiro), there is an
  $H$-morphism
  $
    j : Hom_H (k G, M) -> M
  $
  which induces an isomorphism
  $
    J^* = (j^* res) : H^* (G, Hom_H (k G, M)) -> H^* (H, M).
  $
  Given the stated action of $H^(e v) (G, k)$ on $H^* (H, M)$ and the fact that
  $
    j^* : H^* (H, Hom_H (k G, M)) -> H^* (H, M)
  $
  is an $H^(e v) (H, k)$-module homomorphism, it follows that $J^*$ is an
  $H^(e v) (G, k)$-module isomorphism, and the corollary follows from the
  theorem since $Hom_H (k G, M)$ is a finite sum of copies of $M$ as a
  $k$-module.
]

