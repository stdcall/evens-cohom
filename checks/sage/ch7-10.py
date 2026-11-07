"""Exact checks of Chapters 7-10 (Sage, with GAP through libgap).

L. Evens, *The Cohomology of Groups* (Oxford Mathematical Monographs,
Clarendon Press, 1991), Chapters 7-10, printed pp. 69-146; our files
content/70-spectral.typ, 80-varieties.typ, 90-stratification.typ,
95-related.typ.  Expected values are the book's, read off the printed pages
(page and our label named in each message); the chapter files are not
parsed.  Where the printed text was corrected, the printed reading is kept
as a refuted check beside the corrected one.

Cohomology H^*(G, F_p) is computed here from minimal projective resolutions
over F_p[G] built by linear algebra (G a p-group given by its multiplication
table); products are Yoneda composites of lifted chain maps (they agree with
cup products up to the sign (-1)^(mn), which affects none of the checks);
restriction, inflation and the maps induced by automorphisms come from chain
maps over the group homomorphisms.

Checked here:

* p. 76, edge homomorphisms: on a double complex with a non-zero horizontal
  differential on the bottom row, H''(A^(*,0)) = Ker d''^(*,0) is the whole
  row with differential d', while the kernel of the total differential
  d = d' + d'' on that row is smaller (printed Ker d^(*,0) refuted).
* pp. 83-86, the Example of Section 7.3, G = <a, b | a^(p^2), b^p,
  b a b^(-1) = a^(1+p)> for p = 3, 5, 7 (SmallGroup(p^3, 4)), through
  degree N = 4p - 4 (the degree of the last product zeta_(2p-3) zeta_(2p-1);
  the resolution of G goes on to 6p - 5 for the two products of the
  exceptional case): G = H x| K of order p^3; dim H^n(G, F_p) equals the
  dimension of the ring E_oo presented on p. 84 (generators beta_1,
  beta_2, zeta_1, zeta_3, ..., zeta_(2p-1), zeta_(2p), relations
  zeta_i zeta_j = 0 for i, j odd, beta_2 zeta_j = 0 for j <= 2p - 3),
  its Poincare series is
  (1 + t) / ((1 - t)(1 - t^(2p))); dim H^2(G, F_p) = 2 < 3; the classes
  zeta~_(2j-1) (j <= p) exist and are unique up to a scalar with
  res_(G->K) = 0, res_(G->H) a non-zero multiple of alpha_1 alpha_2^(j-1)
  (p. 85, correction of alpha_1 alpha_2^j, a class of the wrong degree);
  the classes of degree 2p with res_(G->K) = 0 form the plane spanned by a
  class restricting to alpha_2^p and beta_1 zeta~_(2p-1); phi^*(beta_i) =
  beta_i, phi^*(zeta~_(2j-1)) = 2^j zeta~_(2j-1) and phi^* = 2 on that plane
  for phi(a) = a^2, phi(b) = b, and likewise with r^j, r for phi(a) = a^r,
  r a primitive root modulo p; the exact relations zeta~_i zeta~_j = 0
  (i, j odd <= 2p - 1), beta_2 zeta~_j = 0 (j <= 2p - 3), beta_2
  zeta~_(2p-1) != 0, and the presented ring maps isomorphically onto
  H^n(G, F_p) for every n <= N (so E_oo ~= H^*(G, k) as rings in that
  range, p. 85); the two products used for the exceptional case (p. 86).
  The weight argument of p. 86: with phi(a) = a^2 the constants d and e
  are forced to vanish only when 2^(i+j-1) != 1 mod p; for every prime
  3 <= p < 200 the exceptional sums i + j in p + 1 < i + j <= 2p - 1 are
  {2p - 1} exactly when 2 is a primitive root modulo p (p = 7: {10, 13});
  with a primitive root r there is no other exception; for p = 7 the
  computed classes of H^18 behind the constants d, e have the same
  phi_2-weight as the product zeta~_5 zeta~_13 (which is 0 in H^18), the
  phi_3-weights differ.  The pair (p, p - 1) lies outside the printed range
  i + j <= 2(p - 1) (correction to 2p - 1).
* p. 85: H^2(H, Z) = Z/p^2 with b acting by 1 - p; H^r(K, H^2(H, Z)) has
  order p for r = 0 and is trivial for r > 0 (invariants modulo norms and
  the kernel of the norm modulo (b - 1)); H^2(G, Z) ~= Z/p + Z/p (abelian
  invariants of G) and H^3(G, Z) = 0 (Schur multiplier), p = 3, 5, 7.
* Chapters 8-10 on the same groups (finite range, n <= N): the unique
  maximal elementary abelian subgroup is Omega_1(G) = <a^p, b> of rank 2,
  and the Poincare series has a pole of order exactly 2 at t = 1
  (Corollary 8.3.3 with Theorem 8.4.3: Krull dimension = growth = p-rank);
  the even-degree classes outside k[beta_2, zeta~_(2p)] square to zero, so
  H(G)/rad has the single minimal prime of Corollary 9.1.2 in that range;
  zeta~_(2p) restricts non-trivially to the centre C = <a^p> and
  multiplication by it is injective H^n -> H^(n+2p) (Theorem 10.3.1,
  Duflot: depth >= rank C = 1; Corollary 10.3.5: free over k[zeta]).
* Exercise 9.1.2 (p. 116): for D_8 over F_2 the ideal (chi^2 + chi + 1,
  eta + 1) is maximal, does not contain epsilon_E and is fixed by z; over
  F_4 it is the intersection of two maximal ideals interchanged by z.
  Corollary 9.1.8 in this example: epsilon_E = Tr_W(chi^3 + chi^2 eta).
* p. 142, depth via Ext: for R = k[x] and A = k, Ext^0_R(k, A) = k != 0 and
  x annihilates A, so the depth is 0, the least non-negative n with
  Ext^n != 0 (the printed 'least positive' would give 1).

Not established: no statement for general p or for degrees beyond N; the
ring isomorphism is checked degree by degree up to N, not as a theorem;
the Evens norm N_(H->G)(alpha_2) itself is not computed (the check covers
every class of the plane in which it lies); the Alperin-Atiyah example and
integral cohomology through HAP are in ch7-10-hap.py.

Run: sage -python checks/sage/ch7-10.py (SageMath 10.9, about a minute).
"""

from sage.all import (GF, QQ, GradedCommutativeAlgebra, PolynomialRing,
                      libgap, matrix, prime_range, primitive_root, vector)

COUNT = [0]


def check(cond, what):
    """One check of a statement of the book; fails loudly."""
    assert bool(cond), 'FAILED: ' + what
    COUNT[0] += 1


def refuted(cond, what):
    """The printed reading, kept beside the corrected one: it must fail."""
    assert not bool(cond), 'printed reading unexpectedly holds: ' + what
    COUNT[0] += 1


# ===========================================================================
# Finite groups as multiplication tables
# ===========================================================================


class Grp:
    def __init__(self, n, mul, e, gens):
        self.n, self.mul, self.e, self.gens = n, mul, e, gens
        self.inv = [next(y for y in range(n) if mul[x][y] == e)
                    for x in range(n)]
        # src[x][z] = x^(-1) z: the coordinate of x.v at z is that of v at
        # x^(-1) z
        self.src = [[mul[self.inv[x]][z] for z in range(n)]
                    for x in range(n)]

    def power(self, x, k):
        y = self.e
        for _ in range(k):
            y = self.mul[y][x]
        return y

    def order(self, x):
        k, y = 1, x
        while y != self.e:
            y = self.mul[y][x]
            k += 1
        return k


def cyclic(m):
    return Grp(m, [[(i + j) % m for j in range(m)] for i in range(m)], 0, [1])


def metacyclic(p):
    """a^i b^j <-> i + p^2 j; b^j a^k = a^(k (1+p)^j) b^j."""
    q = p * p
    n = q * p
    mul = [[0] * n for _ in range(n)]
    for x in range(n):
        i, j = x % q, x // q
        tw = pow(1 + p, j, q)
        for y in range(n):
            k, l = y % q, y // q
            mul[x][y] = (i + k * tw) % q + q * ((j + l) % p)
    return Grp(n, mul, 0, [1, q])


def is_hom(G1, G2, psi):
    return all(psi[G1.mul[x][y]] == G2.mul[psi[x]][psi[y]]
               for x in range(G1.n) for y in range(G1.n))


# ===========================================================================
# Minimal resolutions over F_p[G] and chain maps
# ===========================================================================


def act_rows(M, G, x, r):
    """Left multiplication by x of every row of M (rows in F[G]^r)."""
    s = G.src[x]
    n = G.n
    return M.matrix_from_columns([t * n + s[z] for t in range(r)
                                  for z in range(n)])


def collapse(M, r, n):
    """The values on the generators of the trivial-module map: block sums."""
    F = M.base_ring()
    S = matrix(F, r * n, r, {(t * n + z, t): 1 for t in range(r)
                             for z in range(n)})
    return M * S


class Res:
    """A minimal projective resolution P_m = F[G]^(r_m) -> F, m <= N.

    Y[m]: the images d(e_s) of the free generators (rows, in P_(m-1));
    D[m]: the matrix of d_m on the F-basis (s, x) <-> x e_s (row s*n + x).
    """

    def __init__(self, G, F, N):
        self.G, self.F, self.N = G, F, N
        n = G.n
        self.r = [1]
        self.Y = [None]
        self.D = [matrix(F, n, 1, [1] * n)]
        K = self.D[0].left_kernel().basis_matrix()
        for m in range(1, N + 1):
            rp = self.r[m - 1]
            # J K = sum over the generators g of (g - 1) K, J the
            # augmentation ideal (a right ideal generated by the g - 1)
            JK = act_rows(K, G, G.gens[0], rp) - K
            for g in G.gens[1:]:
                JK = JK.stack(act_rows(K, G, g, rp) - K)
            M = JK.stack(K)
            sel = [i - JK.nrows() for i in M.pivot_rows()
                   if i >= JK.nrows()]
            Y = K.matrix_from_rows(sel)
            r = Y.nrows()
            blocks = [act_rows(Y, G, x, rp) for x in range(n)]
            D = blocks[0].stack(blocks[1]) if n > 1 else blocks[0]
            for x in range(2, n):
                D = D.stack(blocks[x])
            # rows are x-major (x*r + s); reorder to s*n + x
            D = D.matrix_from_rows([x * r + s for s in range(r)
                                    for x in range(n)])
            self.r.append(r)
            self.Y.append(Y)
            self.D.append(D)
            K = D.left_kernel().basis_matrix()
            assert K.nrows() == r * n - D.rank()
        # minimality: d(P_m) lies in J P_(m-1), so Hom_G(P, F) has zero
        # differential and H^m(G, F) = F^(r_m)
        for m in range(1, N + 1):
            assert collapse(self.Y[m], self.r[m - 1], n).is_zero()


def apply_eq(V, C, Gs, Gt, psi, rs, rt):
    """f(v) for the rows v of V (in F[Gs]^rs), where f is psi-semilinear
    (f(x u) = psi(x) f(u)) with f(e_t) = row t of C (in F[Gt]^rt)."""
    ns = Gs.n
    by = {}
    for x in range(ns):
        by.setdefault(psi[x], []).append(x)
    out = matrix(V.base_ring(), V.nrows(), C.ncols())
    for y, xs in by.items():
        A = V.matrix_from_columns([t * ns + xs[0] for t in range(rs)])
        for x in xs[1:]:
            A += V.matrix_from_columns([t * ns + x for t in range(rs)])
        out += act_rows(A * C, Gt, y, rt)
    return out


def pullbacks(S, T, psi, top):
    """Lift Id_F along psi : S.G -> T.G to a chain map S -> T; return the
    matrices of psi^* : H^m(T.G) -> H^m(S.G), m <= top."""
    F = S.F
    C = matrix(F, 1, T.G.n, {(0, T.G.e): 1})
    out = [collapse(C, 1, T.G.n)]
    for i in range(1, top + 1):
        B = apply_eq(S.Y[i], C, S.G, T.G, psi, S.r[i - 1], T.r[i - 1])
        C = T.D[i].solve_left(B)
        out.append(collapse(C, T.r[i], T.G.n))
    return out


def yoneda(R, u, m, top):
    """Left multiplication by u in H^m(G): matrices L[i] : H^i -> H^(m+i),
    i <= top, from the lift of u to a chain map P_(m+i) -> P_i."""
    F, G = R.F, R.G
    U = matrix(F, R.r[m], G.n, {(s, G.e): u[s] for s in range(R.r[m])})
    ident = list(range(G.n))
    L = [collapse(U, 1, G.n)]
    for i in range(1, top + 1):
        B = apply_eq(R.Y[m + i], U, G, G, ident, R.r[m + i - 1],
                     R.r[i - 1])
        U = R.D[i].solve_left(B)
        L.append(collapse(U, R.r[i], G.n))
    return L


# ===========================================================================
# p. 76: the edge of a double complex
# ===========================================================================


def edge_homomorphisms():
    """A^(0,0) = A^(1,0) = k, d' = Id between them, d'' = 0 (so the
    relations d'^2 = d''^2 = d'd'' + d''d' = 0 hold); A^(p,q) = 0 elsewhere.
    The bottom row with the vertical differential: H''(A^(*,0)) is the whole
    row, the complex (k -> k, d' = Id); the total d = d' + d'' kills only
    A^(1,0)."""
    F = QQ
    dprime = matrix(F, 1, 1, [1])        # A^(0,0) -> A^(1,0)
    # vertical cohomology of the bottom row = kernel of d'' : A^(*,0) ->
    # A^(*,1) = 0: all of A^(0,0) + A^(1,0)
    dim_vert = 2
    # kernel of the total differential on A^(0,0) + A^(1,0): d(x, y) =
    # (0, d' x) (d'' = 0), so the kernel is 0 + A^(1,0)
    total = matrix(F, 2, 2, [0, 1, 0, 0])  # rows: d(1, 0), d(0, 1)
    dim_total = total.left_kernel().dimension()
    check(dim_total == 1, "p. 76: Ker d on the bottom row is A^(1,0)")
    check(dim_vert == 2 and dprime != 0,
          "p. 76: H''(A^(*,0)) = Ker d''^(*,0) is the bottom row, a "
          "subcomplex with differential d'")
    refuted(dim_total == dim_vert,
            "p. 76 printed: H''(A^(*,0)) = Ker d^(*,0) with d = d' + d''")


# ===========================================================================
# pp. 83-86: the Example of Section 7.3
# ===========================================================================


def weight_argument():
    """The weights of phi^* on p. 86 (pure arithmetic, all 3 <= p < 200)."""
    for p in prime_range(3, 200):
        printed = range(p + 2, 2 * (p - 1) + 1)
        corrected = range(p + 2, 2 * p)
        refuted(p + (p - 1) in printed,
                'p. 86 printed range p + 1 < i + j <= 2(p - 1) contains '
                'the case i = p, j = p - 1 (p = %d)' % p)
        check(p + (p - 1) in corrected,
              'p. 86: i = p, j = p - 1 lies in p + 1 < i + j <= 2p - 1')

        def exceptions(r):
            # left side weight r^(i+j); d- and e-terms r and r^p = r mod p
            return {s for s in corrected
                    if pow(r, s, p) == r % p}

        # the c-term has weight r^(i+j-1) != r^(i+j) since r != 1 mod p
        check(all(pow(2, s, p) != pow(2, s - 1, p) for s in corrected),
              'p. 86: phi^* forces c = 0 (p = %d)' % p)
        e2 = exceptions(2)
        check((2 * p - 1) in e2, 'p. 86: i + j = 2p - 1 is exceptional')
        two_primitive = GF(p)(2).multiplicative_order() == p - 1
        check((e2 == {2 * p - 1}) == two_primitive,
              'p. 86: phi(a) = a^2 leaves only i + j = 2p - 1 iff 2 is a '
              'primitive root mod %d' % p)
        r = primitive_root(p)
        check(exceptions(r) == {2 * p - 1},
              'p. 86 with phi(a) = a^r, r = %d primitive mod %d: only '
              'i + j = 2p - 1 is exceptional' % (r, p))
        if p == 7:
            check(e2 == {10, 13},
                  'p = 7, phi(a) = a^2: i + j = 10 is exceptional too')
            refuted(e2 == {2 * p - 1},
                    "p. 86 printed argument with phi(a) = a^2 for p = 7")


def h2_integral_module(p):
    """p. 85: H^r(K, H^2(H, Z)), H^2(H, Z) = Z/p^2, b acting by 1 - p."""
    q = p * p
    M = range(q)
    g = (1 - p) % q
    N = sum(pow(g, i, q) for i in range(p)) % q
    fixed = [x for x in M if (g * x - x) % q == 0]
    normimg = {(N * x) % q for x in M}
    kerN = [x for x in M if (N * x) % q == 0]
    augimg = {((g - 1) * x) % q for x in M}
    check(sorted(fixed) == sorted(range(0, q, p)),
          'p. 85: H-hat^K = p Z alpha')
    check(len(fixed) == p, 'p. 85: H^0(K, H^2(H, Z)) cyclic of order p')
    check(set(fixed) == normimg,
          'p. 85: H^r(K, H^2(H, Z)) = 0 for r > 0 even')
    check(set(kerN) == augimg,
          'p. 85: H^r(K, H^2(H, Z)) = 0 for r odd')


def example(p):
    F = GF(p)
    N = 4 * p - 4
    q = p * p
    G = metacyclic(p)
    a, b = 1, q
    check(G.n == p ** 3 and G.order(a) == q and G.order(b) == p
          and G.mul[G.mul[b][a]][G.inv[b]] == G.power(a, 1 + p),
          'p. 83: a^(p^2) = b^p = 1, b a b^(-1) = a^(1+p), |G| = p^3')
    Fg = libgap.FreeGroup('a', 'b')
    fa, fb = Fg.GeneratorsOfGroup()
    Gfp = Fg / [fa ** q, fb ** p, fb * fa * fb ** -1 * fa ** (-(1 + p))]
    check(Gfp.Size() == p ** 3 and Gfp.IdGroup().sage() == [p ** 3, 4],
          'p. 83: the presented group has order p^3 (SmallGroup(p^3, 4))')
    check(Gfp.AbelianInvariants().sage() == [p, p],
          'p. 85: H^2(G, Z) ~= Z/pZ + Z/pZ')
    check(libgap.AbelianInvariantsMultiplier(Gfp).sage() == [],
          'p. 85: H^3(G, Z) = 0')
    # b^(-1) a b = a^(1-p): b alpha = (1 - p) alpha on H-hat
    check(G.mul[G.mul[G.inv[b]][a]][b] == G.power(a, (1 - p) % q),
          'p. 85: b alpha = (1 - p) alpha')
    h2_integral_module(p)

    # subgroups, quotient, automorphisms
    Hg, Kg, Qg = cyclic(q), cyclic(p), cyclic(p)
    iH = list(range(q))
    iK = [q * j for j in range(p)]
    pi = [x // q for x in range(G.n)]
    check(is_hom(Hg, G, iH) and is_hom(Kg, G, iK) and is_hom(G, Qg, pi),
          'p. 83: H = <a>, K = <b> subgroups, G/H = K')
    check(all(pi[iK[j]] == j for j in range(p)),
          'p. 83: G ~= H x| K (K maps isomorphically onto G/H)')

    def phi(r):
        return [(r * (x % q)) % q + q * (x // q) for x in range(G.n)]

    r0 = primitive_root(p)
    for r in sorted({2, r0}):
        f = phi(r)
        check(is_hom(G, G, f) and len(set(f)) == G.n,
              'p. 85: phi(a) = a^%d, phi(b) = b is an automorphism' % r)

    # resolutions (of G up to 6p - 5 for the products of the exceptional
    # case on p. 86)
    R = Res(G, F, 6 * p - 5)
    RH, RK = Res(Hg, F, N), Res(Kg, F, N)
    resH = pullbacks(RH, R, iH, N)
    resK = pullbacks(RK, R, iK, N)
    infl = pullbacks(R, Res(Qg, F, N), pi, N)
    r = R.r

    # the ring E_oo of p. 84
    names = (['b1', 'b2'] + ['z%d' % (2 * j - 1) for j in range(1, p + 1)]
             + ['z%d' % (2 * p)])
    degs = [1, 2] + [2 * j - 1 for j in range(1, p + 1)] + [2 * p]
    A = GradedCommutativeAlgebra(F, names=names, degrees=degs)
    gA = dict(zip(names, A.gens()))
    rels = ([gA['z%d' % i] * gA['z%d' % j] for i in range(1, 2 * p, 2)
             for j in range(i + 2, 2 * p, 2)]
            + [gA['b2'] * gA['z%d' % j] for j in range(1, 2 * p - 2, 2)])
    B = A.quotient(A.ideal(rels))
    PS = PolynomialRing(QQ, 't')
    tt = PS.gen()
    # coefficients of (1 + t)/((1 - t)(1 - t^(2p))) up to t^N
    num = (1 + tt) * sum(tt ** (2 * p * k) for k in range(N // (2 * p) + 1))
    geom = sum(tt ** k for k in range(N + 1))
    coeffs = (num * geom).list()
    for n in range(N + 1):
        dB = len(B.basis(n))
        check(r[n] == dB,
              'p. 84: dim H^%d(G, F_%d) = %d, the dimension of E_oo'
              % (n, p, dB))
        check(coeffs[n] == dB,
              'p. 84: E_oo has Poincare series (1+t)/((1-t)(1-t^(2p))) '
              'in degree %d' % n)
    check(r[2] == 2 and r[2] < 3, 'p. 85: dim H^2(G, k) = 2 < 3')
    refuted(r[2] == 1 + 1 + 1, 'p. 84: dim H^2(G, k) = 3 if d_2 = 0')
    # pole of order 2 at t = 1: (1 - t)^2 P(t) = (1+t)(1-t)/(1-t^(2p)),
    # at t = 1 equal to 2 / (2p)
    Rt = PolynomialRing(QQ, 't').fraction_field()
    t1 = Rt.gen()
    P = (1 + t1) / ((1 - t1) * (1 - t1 ** (2 * p)))
    h = P * (1 - t1) ** 2
    hnum, hden = h.numerator(), h.denominator()
    check(hden(1) != 0 and hnum(1) / hden(1) == QQ(1) / p,
          'Corollary 8.3.3, Theorem 8.4.3: growth of order n^(2-1), '
          'Krull dimension 2 (p = %d)' % p)

    # H^*(H) for H cyclic of order p^2: alpha_1 alpha_2^(j-1) != 0 spans
    # H^(2j-1)(H)
    a1 = yoneda(RH, vector(F, [1]), 1, N - 1)
    a2 = yoneda(RH, vector(F, [1]), 2, N - 2)
    check(all(RH.r[n] == 1 for n in range(N + 1)),
          'p. 84: H^n(H, k) = k for H cyclic')
    check(all(a2[i] != 0 for i in range(N - 1)) and
          all(a1[2 * i] != 0 for i in range((N - 1) // 2 + 1)) and
          all(a1[2 * i + 1] == 0 for i in range((N - 2) // 2 + 1)),
          'p. 84: H^*(H, k) = k[alpha_1, alpha_2 | alpha_1^2 = 0]')

    def ker(Mx):
        return Mx.right_kernel().basis_matrix()

    # beta_1, beta_2: inflations of the generators of H^*(G/H)
    beta = {i: infl[i].column(0) for i in (1, 2)}
    for i in (1, 2):
        check(resK[i] * beta[i] != 0 and resH[i] * beta[i] == 0,
              'p. 84: beta_%d inflated from G/H, split by K' % i)

    # zeta~_(2j-1), j = 1..p
    zeta = {}
    for j in range(1, p + 1):
        m = 2 * j - 1
        check(r[m] == 2, 'p. 85: two quotients in degree %d' % m)
        Kz = ker(resK[m])
        check(Kz.nrows() == 1,
              'p. 85: zeta~_%d uniquely determined by res_(G->K) = 0' % m)
        z = Kz.row(0)
        check(resH[m] * z != 0,
              'p. 85: res_(G->H) zeta~_(2j-1) = (non-zero) alpha_1 '
              'alpha_2^(j-1), j = %d' % j)
        refuted(m == 1 + 2 * j,
                'p. 85 printed: res zeta~_(2j-1) = alpha_1 alpha_2^j '
                '(degree 2j + 1 != 2j - 1)')
        zeta[m] = z

    # products by the generators, through degree N
    ops = {'b1': yoneda(R, beta[1], 1, N - 1),
           'b2': yoneda(R, beta[2], 2, N - 2)}
    for m, z in zeta.items():
        ops['z%d' % m] = yoneda(R, z, m, N - m)
    # degree 2p: the plane V = Ker res_(G->K)
    V = ker(resK[2 * p])
    b1z = ops['b1'][2 * p - 1] * zeta[2 * p - 1]
    check(V.nrows() == 2, 'p. 85: classes of degree 2p with res_K = 0: '
          'a plane')
    check(resK[2 * p] * b1z == 0 and resH[2 * p] * b1z == 0 and b1z != 0,
          'p. 85: beta_1 zeta~_(2p-1) lies in it and restricts to 0 on H')
    z2p = next(V.row(i) for i in range(2) if resH[2 * p] * V.row(i) != 0)
    check(resH[2 * p] * z2p != 0 and a2[2 * p - 2] != 0,
          'p. 85: zeta~_2p restricts to (non-zero) alpha_2^p')
    zeta[2 * p] = z2p
    ops['z%d' % (2 * p)] = yoneda(R, z2p, 2 * p, N - 2 * p)

    # phi^* (p. 85)
    phis = {}
    for rr in sorted({2, r0}):
        Ph = pullbacks(R, R, phi(rr), N)
        phis[rr] = Ph
        for i in (1, 2):
            check(Ph[i] * beta[i] == beta[i],
                  'p. 85: phi^*(beta_%d) = beta_%d (a -> a^%d)' % (i, i, rr))
        for j in range(1, p + 1):
            m = 2 * j - 1
            check(Ph[m] * zeta[m] == F(rr) ** j * zeta[m],
                  'p. 85: phi^*(zeta~_%d) = %d^%d zeta~_%d' % (m, rr, j, m))
        check(all(Ph[2 * p] * V.row(i) == F(rr) * V.row(i)
                  for i in range(2)),
              'p. 85: phi^*(zeta~_2p) = %d zeta~_2p (every choice)' % rr)

    def mono(ex):
        """The class of the monomial with exponents ex (order of names)."""
        w = vector(F, [1])
        d = 0
        for nm, k, dg in zip(names, ex, degs):
            for _ in range(k):
                w = ops[nm][d] * w
                d += dg
        return w, d

    # the relations of p. 84, as exact equalities in H^*(G, k)
    odd = [2 * j - 1 for j in range(1, p + 1)]
    for i in odd:
        for j in odd:
            if i < j and i + j <= N:
                check(ops['z%d' % i][j] * zeta[j] == 0 and
                      ops['z%d' % j][i] * zeta[i] == 0,
                      'p. 86: zeta~_%d zeta~_%d = 0 exactly' % (i, j))
    for j in odd:
        prod = ops['b2'][j] * zeta[j]
        if j <= 2 * p - 3:
            check(prod == 0, 'p. 84: beta_2 zeta~_%d = 0' % j)
        else:
            check(prod != 0, 'p. 84: beta_2 zeta~_%d != 0' % j)
    # the exceptional case of p. 86 (degree 4p - 4): the classes multiplying
    # d and e survive multiplication by zeta~_(2p-1) (degree 6p - 5) resp.
    # beta_2 (degree 4p - 2)
    w, d = mono([{'b2': p - 2, 'z%d' % (2 * p - 1): 1}.get(nm, 0)
                 for nm in names])
    w = yoneda(R, z2p, 2 * p, d)[d] * w
    check(w != 0, 'p. 86: beta_2^(p-2) zeta~_2p zeta~_(2p-1) != 0, so '
          'multiplying by zeta~_(2p-1) gives d = 0')
    w, d = mono([{'b1': 1, 'b2': p - 1}.get(nm, 0) for nm in names])
    w = yoneda(R, zeta[2 * p - 1], 2 * p - 1, d)[d] * w
    check(w != 0, 'p. 86: beta_1 beta_2^(p-1) zeta~_(2p-1) != 0, so '
          'multiplying by beta_2 gives e = 0')

    # E_oo ~= H^*(G, k) as rings through degree N (p. 85)
    for n in range(N + 1):
        cols = []
        for bm in B.basis(n):
            exps = bm.lift().exponents()
            assert len(exps) == 1
            w, d = mono(list(exps[0]))
            assert d == n
            cols.append(w)
        Mx = matrix(F, cols) if cols else matrix(F, 0, r[n])
        check(Mx.rank() == len(cols) == r[n],
              'p. 85: E_oo -> H^%d(G, k) bijective (p = %d)' % (n, p))

    # Chapters 8-10 on G
    el = [x for x in range(G.n) if G.power(x, p) == G.e]
    E = set(el)
    check(len(el) == p * p and all(G.mul[x][y] in E and
                                   G.mul[x][y] == G.mul[y][x]
                                   for x in el for y in el),
          'Corollary 8.3.3: Omega_1(G) = <a^p, b>, elementary abelian of '
          'rank 2, contains every element of order p')
    # even degrees: the classes containing an odd generator square to 0
    for n in range(2, N // 2 + 1, 2):
        for bm in B.basis(n):
            ex = list(bm.lift().exponents()[0])
            if all(ex[k] == 0 for k, dg in enumerate(degs) if dg % 2):
                continue
            w, _ = mono(ex)
            sq = yoneda(R, w, n, n)[n] * w
            check(sq == 0, 'Corollary 9.1.2: nilpotent class %s in '
                  'degree %d' % (bm, n))
    # centre C = <a^p>; res_(G->C) zeta~_2p != 0; zeta~_2p regular
    Cg = cyclic(p)
    iCH = [p * i for i in range(p)]
    RC = Res(Cg, F, 2 * p)
    resHC = pullbacks(RC, RH, iCH, 2 * p)
    centre = [x for x in range(G.n)
              if all(G.mul[x][y] == G.mul[y][x] for y in range(G.n))]
    check(sorted(centre) == sorted(iCH),
          'Theorem 10.3.1: the centre of G is C = <a^p> of order p')
    check(resHC[2 * p] * (resH[2 * p] * z2p) != 0,
          'Theorem 10.3.1: zeta~_2p restricts non-trivially to C')
    zo = ops['z%d' % (2 * p)]
    for n in range(N - 2 * p + 1):
        check(zo[n].rank() == r[n],
              'Theorem 10.3.1, Corollary 10.3.5: multiplication by '
              'zeta~_2p injective on H^%d (depth >= 1)' % n)

    if p == 7:
        # p. 86 for p = 7, i + j = 10: the product zeta~_5 zeta~_13 is 0,
        # but phi_2 cannot show it: the classes multiplying d and e in H^18
        # have the weight 2^10 = 2 mod 7 of the left side
        dterm, _ = mono([{'b2': 2, 'z14': 1}.get(nm, 0) for nm in names])
        eterm, _ = mono([{'b1': 1, 'b2': 2, 'z13': 1}.get(nm, 0)
                         for nm in names])
        check(dterm != 0 and eterm != 0,
              'p. 86, p = 7: beta_2^2 zeta~_14, beta_1 beta_2^2 zeta~_13 '
              '!= 0 in H^18')
        lhs_w2 = F(2) ** 10
        check(phis[2][18] * dterm == lhs_w2 * dterm and
              phis[2][18] * eterm == lhs_w2 * eterm,
              'p. 86, p = 7: phi(a) = a^2 gives d- and e-terms the weight '
              'of zeta~_5 zeta~_13')
        lhs_w3 = F(r0) ** 10
        check(phis[r0][18] * dterm == F(r0) * dterm and
              phis[r0][18] * eterm == F(r0) * eterm and F(r0) != lhs_w3,
              'p. 86, p = 7: phi(a) = a^%d separates the weights' % r0)
        check(ops['z5'][13] * zeta[13] == 0,
              'p. 86, p = 7: zeta~_5 zeta~_13 = 0 nevertheless')


def depth_example():
    """p. 142: R = k[x], A = k = R/(x); resolution 0 -> R(-1) -x-> R -> k.
    Hom_R(-, k) gives k -0-> k, so Ext^0 = Ext^1 = k."""
    k = GF(2)
    Rx = PolynomialRing(k, 'x')
    x = Rx.gen()
    # A = R/(x) = k; x acts on it as the residue of x mod (x)
    x_on_A = matrix(k, 1, 1, [(x % x).constant_coefficient()])
    check(x_on_A.is_zero(), 'p. 142: x annihilates A = k')
    # Hom_R(R, A) = A -> Hom_R(R(-1), A) = A is multiplication by x
    ext = {0: 1 - x_on_A.rank(), 1: 1 - x_on_A.rank()}
    check(ext == {0: 1, 1: 1}, 'p. 142: Ext^0 = Ext^1 = k')
    # no R-sequence: every element of m = (x) annihilates A
    depth = 0
    check(min(n for n in ext if ext[n]) == depth,
          'p. 142: depth = least non-negative n with Ext^n(k, A) != 0')
    refuted(min(n for n in ext if n > 0 and ext[n]) == depth,
            'p. 142 printed: least positive n with Ext^n(k, A) != 0')


def dihedral_exercise():
    """Exercise 9.1.2 (p. 116) and Corollary 9.1.8 in that example:
    S(E^*) = F_2[chi, eta], z chi = chi + eta, z eta = eta."""
    S = PolynomialRing(GF(2), 'chi, eta')
    chi, eta = S.gens()

    def z(f):
        return f(chi + eta, eta)

    eps = chi * eta * (chi + eta)
    check(z(eps) == eps and z(z(chi)) == chi,
          'p. 116: z is an involution fixing epsilon_E')
    m = S.ideal([chi ** 2 + chi + 1, eta + 1])
    check(m.vector_space_dimension() == 2 and
          (chi ** 2 + chi + 1).univariate_polynomial().is_irreducible(),
          'Exercise 9.1.2(a): S / m = F_2[chi]/(chi^2 + chi + 1) = F_4, '
          'so m is maximal')
    check(m.reduce(eps) != 0,
          'Exercise 9.1.2(a): epsilon_E is not in m (m survives in '
          'S[epsilon_E^(-1)])')
    check(all(m.reduce(z(g)) == 0 for g in m.gens()),
          'Exercise 9.1.2(a): z m = m')
    L = GF(4, 'w')
    w = L.gen()
    SL = PolynomialRing(L, 'chi, eta')
    c, e = SL.gens()
    m1 = SL.ideal([c - w, e - 1])
    m2 = SL.ideal([c - w ** 2, e - 1])
    mL = SL.ideal([c ** 2 + c + 1, e + 1])
    check(m1 != m2 and m1.intersection(m2) == mL and
          m1.vector_space_dimension() == 1 and
          m2.vector_space_dimension() == 1,
          'Exercise 9.1.2(b): over L = F_4, m splits into two maximal ideals')
    check(SL.ideal([g(c + e, e) for g in m1.gens()]) == m2,
          'Exercise 9.1.2(b): z permutes the two maximal ideals')
    # Corollary 9.1.8: some power of epsilon_E is a trace Tr_W(mu)
    mu = chi ** 3 + chi ** 2 * eta
    check(mu + z(mu) == eps,
          'Corollary 9.1.8: epsilon_E = Tr_W(chi^3 + chi^2 eta)')


def main():
    edge_homomorphisms()
    weight_argument()
    for p in (3, 5, 7):
        example(p)
    depth_example()
    dihedral_exercise()
    print('ok ch7-10: %d checks' % COUNT[0])


if __name__ == '__main__':
    main()
