"""Exact checks of Chapter 7 with GAP's HAP package (Sage, libgap).

L. Evens, *The Cohomology of Groups* (Oxford Mathematical Monographs,
Clarendon Press, 1991), Section 7.3, printed pp. 85-86; our file
content/70-spectral.typ.  Expected values are the book's (page and our
label in each message).  Integral cohomology groups H^n(G, Z) are computed by
HAP (GroupCohomology, a free ZG-resolution and Smith normal forms); this
script needs the GAP package HAP, which ch7-10.py does not.

Checked here:

* Exercise 7.3.3(b) (Alperin-Atiyah, p. 86, label exc:alperin-atiyah): with
  K = <a> x <b> (a of order 4, b of order 2) and H = <x> of order 3, the
  homomorphisms K -> Aut(H) with kernels <a> and <a^2> x <b> exist and give
  semi-direct products G_1, G_2 of order 24 which are not isomorphic
  (SmallGroup(24, 5) = C4 x S3 and SmallGroup(24, 7) = C2 x (C3 x| C4));
  for 1 <= n <= 10, H^n(G_1, Z) ~= H^n(G_2, Z) ~= H^n(K, Z) + H^n(H, Z)^K
  (Exercise 7.3.3(a) additively: H^n(H, Z)^K = Z/3 for n = 0 mod 4, else 0,
  K acting through inversion).
* p. 85, the Example of Section 7.3: for p = 3, 5, 7 and
  G = <a, b | a^(p^2), b^p, b a b^(-1) = a^(1+p)>, H^1(H, Z) = H^3(H, Z) = 0
  for H = <a>, H^2(H, Z) = Z/p^2, H^2(G, Z) ~= Z/p + Z/p, H^3(G, Z) = 0.

Not established: the isomorphism of the integral cohomology *rings* of
Exercise 7.3.3(b) (only the groups, n <= 10), and anything beyond the
degrees named.

Run: sage -python checks/sage/ch7-10-hap.py (SageMath 10.9, HAP 1.70).
"""

from sage.all import libgap

COUNT = [0]


def check(cond, what):
    """One check of a statement of the book; fails loudly."""
    assert bool(cond), 'FAILED: ' + what
    COUNT[0] += 1


def coh(G, n):
    """The abelian invariants of H^n(G, Z), sorted (HAP)."""
    return sorted(libgap.GroupCohomology(G, n).sage())


def alperin_atiyah():
    K = libgap.eval('AbelianGroup([4, 2])')
    a, b = K.GeneratorsOfGroup()
    check(a.Order() == 4 and b.Order() == 2 and K.Size() == 8,
          'p. 86: K = <a> x <b>, a of order 4, b of order 2')
    H = libgap.CyclicGroup(3)
    AutH = libgap.AutomorphismGroup(H)
    inv = next(x for x in AutH.AsList() if x != AutH.One())
    one = AutH.One()
    h1 = libgap.GroupHomomorphismByImages(K, AutH, [a, b], [one, inv])
    h2 = libgap.GroupHomomorphismByImages(K, AutH, [a, b], [inv, one])
    check(h1.Kernel() == K.Subgroup([a]),
          'p. 86: a homomorphism K -> Aut(H) with kernel <a>')
    check(h2.Kernel() == K.Subgroup([a ** 2, b]),
          'p. 86: a homomorphism K -> Aut(H) with kernel <a^2> x <b>')
    G1 = libgap.SemidirectProduct(K, h1, H)
    G2 = libgap.SemidirectProduct(K, h2, H)
    i1, i2 = G1.IdGroup().sage(), G2.IdGroup().sage()
    check(G1.Size() == 24 and G2.Size() == 24 and i1 != i2,
          'p. 86: G_1 and G_2 are not isomorphic')
    check(i1 == [24, 5] and i2 == [24, 7]
          and str(G1.StructureDescription()) == 'C4 x S3'
          and str(G2.StructureDescription()) == 'C2 x (C3 : C4)',
          'p. 86: G_1 = C4 x S3, G_2 = C2 x (C3 x| C4)')
    for n in range(1, 11):
        inv_part = [3] if n % 4 == 0 else []
        expected = sorted(coh(K, n) + inv_part)
        c1, c2 = coh(G1, n), coh(G2, n)
        check(c1 == c2 == expected,
              'p. 86: H^%d(G_1, Z) ~= H^%d(G_2, Z) ~= H^%d(K, Z) + '
              'H^%d(H, Z)^K = %s' % (n, n, n, n, expected))


def example_integral():
    for p in (3, 5, 7):
        q = p * p
        F = libgap.FreeGroup('a', 'b')
        fa, fb = F.GeneratorsOfGroup()
        G = F / [fa ** q, fb ** p, fb * fa * fb ** -1 * fa ** (-(1 + p))]
        G = libgap.Image(libgap.IsomorphismPcGroup(G))
        Hc = libgap.CyclicGroup(q)
        check(coh(Hc, 1) == [] and coh(Hc, 3) == [] and coh(Hc, 2) == [q],
              'p. 85: H^1(H, Z) = H^3(H, Z) = 0, H^2(H, Z) = Z/p^2 '
              '(p = %d)' % p)
        check(coh(G, 2) == [p, p],
              'p. 85: H^2(G, Z) ~= Z/pZ + Z/pZ (p = %d)' % p)
        check(coh(G, 3) == [], 'p. 85: H^3(G, Z) = 0 (p = %d)' % p)


def main():
    libgap.SetInfoLevel(libgap.InfoWarning, 0)  # HAP's notes on viewers
    assert libgap.LoadPackage('hap'), 'the GAP package HAP is required'
    alperin_atiyah()
    example_integral()
    print('ok ch7-10-hap: %d checks' % COUNT[0])


if __name__ == '__main__':
    main()
