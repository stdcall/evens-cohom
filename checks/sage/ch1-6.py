"""Exact checks of the Preface and Chapters 1-6 (Sage).

Run: sage -python checks/sage/ch1-6.py (plain asserts; do not use -O).
The last line of the output is "ok ch1-6: N checks".

Book: L. Evens, The Cohomology of Groups, Oxford Mathematical Monographs,
Clarendon Press, 1991, Chapters 1-6, printed pp. 1-68 (the Preface has no
statement to compute).  Our files: content/10-preliminaries.typ ...
content/60-norm.typ; Chapters 7-10 are checked in ch7-10*.py.  Pages are
printed pages; labels are those of our sources.  Expected values are the
book's statements read off the printed pages; where the printed text was
corrected, the printed reading is kept as a refuted check (`refuted`) beside
the corrected one.

Everything is exact: integers, GF(p), polynomial rings over GF(p) and QQ,
groups in GAP (libgap) turned into multiplication tables.  Three kinds of
machinery are used, each independent of the argument of the book that it
tests:
  * the bar resolution and the normalized bar cochains of a small group
    (formulas of p. 8-9), with cup products by the Alexander-Whitney formula
    of p. 25 (checked here to be a diagonal);
  * free resolutions of F_p over F_p G computed by linear algebra (kernel,
    then generators of the kernel as an F_p G-module: a basis of K / I K for a
    p-group, so that the resolution is minimal; greedy choices with a fixed
    seed otherwise), giving dim H^n(G, M) for any F_p G-module M;
  * the periodic resolution of a cyclic group (p. 5) and its tensor powers,
    with explicit contracting homotopies.

What is checked, by section:

Chapter 1 (pp. 1-3): the actions of G_1 x G_2 on Hom(M, N) and M (x) N
  (p. 1, g_i in G_i) are actions, composing with the diagonal gives the
  diagonal action, and Hom(M, N)^G = Hom_kG(M, N), for G_1 = Z/2, G_2 = Z/3
  and G = Z/3 on permutation modules over QQ.
Section 2.1 (pp. 5-6): the special resolution of Z/q (q <= 8): d d = 0,
  eps d_1 = 0 and the contracting homotopy of p. 5 (eps eta = Id,
  eta eps + d_1 s_0 = Id, s d + d s = Id), over Z; the cohomology of the
  complex Hom_G(X, M) for several integral modules: |G| H^n(G, M) = 0 for
  n > 0 (exc:cyclic-cohomology), H^n(Z/q, Z) = Z/q (n even > 0), 0 (n odd);
  H^n(Z/q, Q) = 0 for n > 0 (p. 29).
  The sentence of p. 13 "the special resolution of k for cyclic groups is
  minimal if k is a field": refuted as printed (k = Q, F_2 with q = 6, and
  q = 1); with the corrected hypothesis "k of characteristic p and G a
  non-trivial p-group" it holds, and these are exactly the cases where
  Im d lies in J X for q <= 12, p in {2, 3, 5, 7} and k = Q.
Section 2.3 (pp. 8-11): the bar resolution of S_3 and of Z/3: d d = 0, the
  contracting homotopy (sigma, s_n), the normalized subcomplex
  d(T_n) <= T_(n-1) (degrees <= 3); the group U = M x G built from a
  (non-normalized) 2-cocycle f: associativity, identity (-f(1|1), 1),
  inverses, i a monomorphism with Ker p = Im i, i(f(x|y)) = u(x) u(y)
  u(xy)^-1, i(xm) = u(x) i(m) u(x)^-1 (G = Z/4, M = Z/2 with the carry
  cocycle plus a coboundary, U cyclic of order 8; G = S_3 acting on Z/3
  through the sign); exc:normalized-cocycles (f - d g with g(x) = f(1|x) is
  normalized); exc:splittings with h : G -> U (as corrected): the
  splittings of S_3 -> Z/2 and of Z/2 x Z/2 -> Z/2 are the i(g(x)) h_0(x)
  with g a derivation, and their i(M)-conjugacy classes are counted by
  H^1(G, M).
Section 2.4 (pp. 11-16): the beginning Q -> P -> I -> 0 of the minimal
  resolution for all 107 groups of order 2^n (n <= 5), 3^n (n <= 4), 5^n
  (n <= 3), 7^n (n <= 2): the proof of
  th:golod-shafarevich: K = Ker f lies in I P (Q_1 = Q, e_0 = 0),
  e_j + d_(j+1) = d d_j, t e(t) = (d t - 1) d(t) + 1,
  r (d_0 + ... + d_(j-1)) >= e_0 + ... + e_j, r >= d, and r > d^2 / 4, with
  r = dim H^2 cross-checked against d + (number of invariants of the Schur
  multiplier) from GAP; the inequality also for all groups of order 64 and
  243 through GAP's multiplier; the printed statement fails for the trivial
  group (d = r = 0), hence "non-trivial" (as in exc:minimal-resolution-
  cohomology); exc:minimal-resolution-cohomology: (a) H^n(G, F_p) != 0 for
  n <= 4 (groups of order 8, 9, 16, 27), (b) for Z/4 and Z/2 x Z/2 over F_2
  and the modules tried, H^n(G, M) = 0 for one n > 0 exactly when M is free.
Section 2.5 (pp. 16-20): exc:poincare-series: dim H^n((Z/p)^d, F_p) =
  binom(n + d - 1, d - 1) for (p, d) = (2, 1..3), (3, 2), n <= 5, and
  (5, 2), n <= 4.
Section 3.2 (pp. 24-26): the Alexander-Whitney map summed from r = 0
  (as corrected) is a chain map X -> X (x) X compatible with the
  augmentations and the diagonal action (S_3 and Z/3, degrees <= 3); the
  printed sum from r = 1 is refuted (it kills X_0 and d D[x] != D d[x]);
  the cup product of bar cochains has the identity 1 and satisfies
  d(fg) = (df) g + (-1)^p f dg (p. 21) with d f = f o d; for Z/2 x Z/2 the
  product is graded commutative only up to a coboundary; the diagonal
  D_(r,s) of the cyclic resolution (p. 25) is a chain map for m <= 7 and
  degrees <= 8, with product coefficient m(m - 1)/2 for r, s odd; the ring
  H^*(Z/m, F_p) in degrees <= 4 computed independently on bar cochains
  (eta(a) = a mod p, xi the carry cocycle): eta^2 = 0 iff p is odd or
  4 | m, eta^2 = xi when p = 2 || m; xi, eta xi, xi^2 non-zero
  (m = 2, 3, 4, 6, 8, 9).
Section 3.3 (pp. 26-29): the Example: delta(eta) = xi (the carry cocycle)
  for Z/p, p xi = d(a -> a) and p xi^2 = d((a -> a) xi) over Z, xi and xi^2
  not coboundaries even mod p (p = 2, 3, 5); H^2(G, Z) = Hom(G, Q/Z) (p. 29,
  exc:h2-hom-qz): the invariants of H^2(G, Z) from the integral bar
  complex equal those of G/G' for Z/4, Z/2 x Z/2, Z/6, S_3, D_8, Q_8, A_4.
Section 3.4 (pp. 29-31): Phi(X, Y) = ((X + Y)^p - X^p - Y^p)/p (p <= 13);
  the addition of W_2(k) is commutative and associative (2-cocycle identity
  for Phi in F_p[X, Y, Z]), (0, 0) is a zero, Phi(aX, aY) = a^p Phi(X, Y);
  exc:witt-vectors: W_2(F_p) = Z/p^2 through n -> n(1, 0) with
  p(1, 0) = (0, 1), so the ladder of p. 31 commutes (p <= 7); W_2(GF(4)),
  W_2(GF(9)) are abelian of exponent p^2 with 0 -> k -> W_2(k) -> k -> 0.
Section 3.5 (pp. 32-33): on bar cochains, H^n((Z/2)^2, F_2) has the basis
  eta_1^a eta_2^b (n <= 4); H^n((Z/3)^2, F_3) has the basis of the
  monomials of Lambda(eta_1, eta_2) (x) F_3[xi_1, xi_2] (n <= 4), with
  xi_i = delta(eta_i) and eta_i^2 = 0, eta_1 eta_2 = -eta_2 eta_1.
Chapter 4 (pp. 35-43): exc:conjugation-isomorphism (a) as corrected,
  f(phi(h') a) = h' f(a), for S_3 on Q^3; th:stable-sylow and
  exc:symmetric-sylow: dim H^n(G, F_p) (from a resolution of G) equals
  dim H^n(P, F_p)^N (from the action of N on H^*(P, F_p) written out by
  hand) for S_3 (p = 3, n <= 8), S_4 (p = 3), A_4 (p = 2), A_5 (p = 2, 3,
  5), S_5 (p = 5, n <= 8), Z/2 x S_3 (p = 2); H^n(S_p, F_p) != 0 exactly for
  n = 0, -1 mod 2(p - 1) (p = 3, 5), N_(S_p)(P)/P = (Z/p)^* acting
  faithfully on P (p = 3, 5, 7); the hypothesis "M trivial" of
  th:stable-sylow cannot be dropped (G = Z/2 x S_3, M the 2-dimensional
  simple module of S_3: H^n(G, M) = 0 but H^n(P, M)^N != 0), as the book
  says after the theorem.
Section 5.1-5.2 (pp. 45-49): the wreath product W = S wr H as a group of
  permutations of X x Y (S = S_3, H = Z/2): a subgroup (exc:wreath-subgroup),
  |W| = |S| |H|^|X|, s^-1 (prod h_x) s = prod h_(s(x)); the action of W on
  M^(x)X (p. 48) is an action; the monomial representation Phi is a
  monomorphism into S(G/H) wr H for (Z/4, Z/2), (Q_8, Z/4), (S_3, Z/3),
  (S_3, Z/2), (A_4, Z/3), while pi : G -> S(G/H) is not injective when
  1 != H is normal (so G is imbedded in S(G/H) wr H, not in S(G/H):
  correction of p. 48); a change of the transversal conjugates Phi by an
  element of H^X; the tensor induced action of p. 46 is an action and is the
  action of Phi(g) of p. 48; the sign epsilon of p. 49 gives an action of
  S_n on graded tensors (n <= 4, degrees in {0, 1, 2}); the modules M_i of
  p. 48: for S_3 wr Z/2 and A the sign module of Z/2 over Q, M_i has the
  character of the module induced from S' wr H of A^(x)i (x) k^(x)(3 - i)
  (as corrected), S' the stabilizer of the set of the first i points (as
  corrected); the printed k^(3-i) (a direct sum) and the pointwise
  stabilizer give the wrong dimension; for G = S_3, H = Z/2 the G-module M_1
  (through Phi) has the character of A induced from H.
Section 5.3 (pp. 50-53): th:nakaoka, additively: dim H^n(S wr H, F_p)
  from a resolution of the wreath product equals sum over i + m = n of
  dim H^i(S, V_m), V_m the degree m part of H^*(H, F_p)^(x)X with S
  permuting factors with the sign of p. 49, for Z/2 wr Z/2 = D_8 (n <= 6),
  Z/2 wr Z/3 (p = 3), Z/3 wr Z/2 (p = 2), Z/3 wr Z/3 (p = 3, n <= 4),
  S_3 wr Z/2 (p = 2, n <= 4); without the sign the count is wrong for
  Z/2 wr Z/3, p = 3.
Section 5.4 (pp. 54-56): prop:odd-degree-sum, prime case: a cyclic group of
  prime order p acting on p points stabilizes no proper non-empty subset
  (p <= 7).
Section 6.3 (pp. 62-64): prop:norm-elementary computed at chain level:
  for E = <g1> x <g2>, F = <g2>, the cosets g1^k, a chain map
  T (x) T -> Q^(x)p of E-modules lifting the identity (E acting through the
  monomial representation, with the sign of p. 49), composed with
  xhat^(x)p for xhat the generator of H^2(F, F_p): N(x_2) = x_2^p -
  x_1^(p - 1) x_2 for p = 2, 3, 5; since reduction mod p is injective on
  the subring generated by H^2(E, Z) in positive degrees and commutes with
  the norm, this is the printed 1 x chi^p - chi^(p-1) x chi; the identity
  prod_i (eta - i xi) = eta^p - xi^(p-1) eta (p <= 13) and the fact that the
  forms of degree p vanishing on the p lines eta = i xi are its multiples.
Section 6.4 (pp. 64-68): Phi(G) = [G, G] G^p and N / [G, N] != 1 for every
  normal N != 1 (all groups of order 16, 27, 32, 81); groups of order 8:
  the four non-elementary abelian ones (Z/8 included: correction of p. 67)
  each have a cyclic normal subgroup of order 4; among the non-elementary
  abelian groups of order p^3 exactly one has exponent p (p = 3, 5); the
  last step of the proof of th:serre for p^(1+2)_+ (p = 3, 5); cor:serre
  for p = 2 on bar cochains: every non-elementary abelian group of order 8
  and 16 has non-zero alpha_i in H^1(G, F_2) with a vanishing product of
  length <= 3, while (Z/2)^2, (Z/2)^3, (Z/2)^4 have none of length <= 3; for
  p = 3, delta(alpha) = 0 for Z/9 and no product of two non-zero
  Bocksteins vanishes for (Z/3)^2.

What these checks do NOT establish.  Each check is a finite computation:
it confirms the statement for the listed groups, modules, primes and
degrees only, and is not a proof of the general statement.  Products,
restriction, corestriction, the norm and Bocksteins are computed for the
listed small cases only; the double coset formula, the Eckmann-Shapiro
lemma, the general properties (N1)-(N5) and (A1)-(A3) of the norm,
Steenrod's lemma, Serre's theorem for odd p beyond the listed step, and the
exercises not named above are not checked.  The corrections of pp. 3, 23,
38 (Exercise 4.1.3), 42, 50, 59 and 61 are settled by reading the
definitions, not here.  Nothing here compares our text with the printed
book.
"""
import itertools
import sys
import random
from math import comb

import numpy as np
from sage.all import (
    GF, QQ, ZZ, ChainComplex, PolynomialRing, binomial, libgap, matrix,
    prime_range, vector,
)

SCOPE = 'ch1-6'
COUNT = [0]


def check(cond, what):
    """The book's statement (or our corrected reading) holds."""
    assert bool(cond), 'FAILED: ' + what
    COUNT[0] += 1


def refuted(cond, what):
    """The printed reading must fail: it is kept as a refuted check."""
    assert not bool(cond), 'printed reading unexpectedly holds: ' + what
    COUNT[0] += 1


def gap(src):
    return libgap.eval(src)


# ---------------------------------------------------------------------------
# Finite groups as multiplication tables (elements 0..N-1)

class TGroup:
    """A finite group given by its multiplication table."""

    def __init__(self, mul, one, gens, name=''):
        self.mul = np.array(mul, dtype=np.int64)
        self.N = len(self.mul)
        self.one = one
        self.inv = [int(np.where(self.mul[g] == one)[0][0]) for g in range(self.N)]
        self.gens = gens
        self.name = name

    def m(self, a, b):
        return int(self.mul[a, b])

    def prod(self, *xs):
        r = self.one
        for x in xs:
            r = self.m(r, x)
        return r


def gap_group(src, name=None):
    """A GAP group as a TGroup; elements in GAP's sorted order."""
    G = gap(src) if isinstance(src, str) else src
    elts = G.AsSSortedList()
    tab = gap('function(e) return List(e, g -> List(e, h -> '
              'PositionSorted(e, g*h))); end')(elts)
    mul = [[int(x) - 1 for x in row] for row in tab]
    one = int(elts.Position(G.Identity())) - 1
    gens = [int(elts.Position(x)) - 1 for x in G.GeneratorsOfGroup()]
    T = TGroup(mul, one, gens, name or str(src))
    T.gap, T.elts = G, elts
    return T


def abelian_group(orders):
    """Z/n_1 x ... x Z/n_k, elements as tuples in lexicographic order."""
    elts = list(itertools.product(*[range(n) for n in orders]))
    pos = {e: i for i, e in enumerate(elts)}
    mul = [[pos[tuple((a + b) % n for a, b, n in zip(x, y, orders))] for y in elts]
           for x in elts]
    gens = [pos[tuple(1 if j == i else 0 for j in range(len(orders)))]
            for i in range(len(orders))]
    T = TGroup(mul, pos[tuple(0 for _ in orders)], gens, 'Z/' + ' x Z/'.join(map(str, orders)))
    T.elts_tuples = elts
    return T


# ---------------------------------------------------------------------------
# Free resolutions of F_p over F_p G and dim H^n(G, M)

def echelon_rows(F, rows):
    M = matrix(F, rows)
    E = M.echelon_form()
    r = M.rank()
    return E.matrix_from_rows(range(r)), r


def is_p_power(n, p):
    while n % p == 0:
        n //= p
    return n == 1


class Resolution:
    """P_n = (F_p G)^(r_n), d_n(e_i) = sum_(j, h) c[n][i, j, h] h e_j.  For a
    p-group the generators of each kernel K lift a basis of K / I K, so the
    resolution is minimal; otherwise they are chosen greedily (pseudo-random
    combinations, fixed seed)."""

    def __init__(self, T, p, top):
        self.T, self.p, self.F = T, p, GF(p)
        N = T.N
        self.minimal = is_p_power(N, p)
        self.rng = random.Random(20261107)
        self.r = [1]
        self.c = [None]
        self.K = []
        D = matrix(self.F, N, 1, [1] * N)          # augmentation P_0 -> k
        for n in range(1, top + 2):
            K = D.left_kernel().basis_matrix()
            self.K.append(K)
            gens = self._generators(K, self.r[-1])
            c = np.array([v.reshape(self.r[-1], N) for v in gens], dtype=np.int64)
            self.c.append(c)
            self.r.append(len(gens))
            D = self._dmatrix(c)

    def act(self, g, v):
        w = np.zeros_like(v)
        w[:, self.T.mul[g]] = v
        return w

    def _dmatrix(self, c):
        rows = [self.act(g, c[i]).reshape(-1) for i in range(c.shape[0]) for g in range(self.T.N)]
        return matrix(self.F, np.array(rows, dtype=np.int64) % self.p)

    def _generators(self, K, r):
        F, p, T = self.F, self.p, self.T
        kdim = K.nrows()
        if kdim == 0:
            return []
        Knp = np.array([[int(x) for x in row] for row in K], dtype=np.int64)
        if self.minimal:
            rows = []
            for v in Knp:
                vv = v.reshape(r, T.N)
                for g in T.gens:
                    rows.append((self.act(g, vv) - vv).reshape(-1) % p)
            S, s = echelon_rows(F, rows)
            # rows of K completing a basis of I K to one of K: a basis of K / I K
            piv = S.stack(K).pivot_rows() if s else K.pivot_rows()
            gens = [Knp[i - s] for i in piv if i >= s]
            assert s + len(gens) == kdim
            return gens
        gens, S, s = [], None, 0
        while s < kdim:
            v = (np.array([self.rng.randrange(p) for _ in range(kdim)], dtype=np.int64) @ Knp) % p
            rows = [self.act(g, v.reshape(r, T.N)).reshape(-1) for g in range(T.N)]
            S2, s2 = echelon_rows(F, (list(S.rows()) if S is not None else []) + rows)
            if s2 > s:
                gens.append(v)
                S, s = S2, s2
        return gens

    def coboundary(self, n, rho=None):
        """delta : Hom_G(P_(n-1), M) -> Hom_G(P_n, M) on column vectors
        (f(e_j))_j; rho[h] the matrix of h on M (None: trivial F_p)."""
        c = self.c[n]
        if rho is None:
            return matrix(self.F, c.sum(axis=2) % self.p)
        m = rho[0].shape[0]
        rs, rt = c.shape[0], c.shape[1]
        A = np.zeros((rs * m, rt * m), dtype=np.int64)
        for i in range(rs):
            for j in range(rt):
                for h in np.nonzero(c[i, j])[0]:
                    A[i * m:(i + 1) * m, j * m:(j + 1) * m] += int(c[i, j, h]) * rho[h]
        return matrix(self.F, A % self.p)

    def dims(self, top, rho=None):
        m = 1 if rho is None else rho[0].shape[0]
        rk = [0] + [self.coboundary(n, rho).rank() for n in range(1, top + 2)]
        return [self.r[n] * m - rk[n] - rk[n + 1] for n in range(top + 1)]


def cohomology_dims(T, p, top, rho=None):
    return Resolution(T, p, top).dims(top, rho)


def perm_module(T, p, action):
    """rho[g] for the permutation module on points 0..n-1, action[g][x]."""
    n = len(action[0])
    out = []
    for g in range(T.N):
        A = np.zeros((n, n), dtype=np.int64)
        for x in range(n):
            A[action[g][x], x] = 1
        out.append(A)
    return out


# ---------------------------------------------------------------------------
# Normalized bar cochains with trivial coefficients

class BarCochains:
    """C^n = functions on (G - 1)^n (normalized cochains), trivial action,
    coefficients in R; (d f)(x_1..x_(n+1)) = f(x_2..) + sum (-1)^i
    f(..x_i x_(i+1)..) + (-1)^(n+1) f(x_1..x_n) (p. 9)."""

    def __init__(self, T, R, top, normalized=True):
        self.T, self.R = T, R
        pts = [g for g in range(T.N) if g != T.one] if normalized else list(range(T.N))
        self.normalized = normalized
        self.tup = {n: list(itertools.product(pts, repeat=n)) for n in range(top + 1)}
        self.idx = {n: {t: i for i, t in enumerate(self.tup[n])} for n in self.tup}
        self._d = {}
        self._span = {}

    def d(self, n):
        """the matrix of d : C^n -> C^(n+1) (columns: n-tuples)."""
        if n not in self._d:
            T, ent = self.T, {}
            for row, t in enumerate(self.tup[n + 1]):
                terms = [(t[1:], 1)]
                for i in range(1, n + 1):
                    x = T.m(t[i - 1], t[i])
                    if self.normalized and x == T.one:
                        continue
                    terms.append((t[:i - 1] + (x,) + t[i + 1:], (-1) ** i))
                terms.append((t[:-1], (-1) ** (n + 1)))
                for s, c in terms:
                    col = self.idx[n][s]
                    ent[(row, col)] = ent.get((row, col), 0) + c
            self._d[n] = matrix(self.R, len(self.tup[n + 1]), len(self.tup[n]),
                                {k: v for k, v in ent.items() if v}, sparse=True)
        return self._d[n]

    def vec(self, n, f):
        return vector(self.R, [f(t) for t in self.tup[n]])

    def cup(self, r, a, s, b):
        """(a u b)(x_1..x_(r+s)) = a(x_1..x_r) b(x_(r+1)..x_(r+s)) (p. 25,
        trivial action)."""
        ia, ib = self.idx[r], self.idx[s]
        return vector(self.R, [a[ia[t[:r]]] * b[ib[t[r:]]] for t in self.tup[r + s]])

    def coboundaries(self, n):
        """echelon basis of d(C^(n-1)) in C^n (field coefficients)."""
        if n not in self._span:
            if n == 0:
                self._span[n] = (matrix(self.R, 0, 1), 0)
            else:
                M = self.d(n - 1).transpose().dense_matrix()
                E = M.echelon_form()
                r = M.rank()
                self._span[n] = (E.matrix_from_rows(range(r)), r)
        return self._span[n]

    def independent_mod_coboundaries(self, n, vecs):
        E, r = self.coboundaries(n)
        if not vecs:
            return True
        M = matrix(self.R, vecs)
        if r:
            M = E.stack(M)
        return M.rank() == r + len(vecs)

    def is_coboundary(self, n, v):
        return not self.independent_mod_coboundaries(n, [v])

    def is_cocycle(self, n, v):
        return (self.d(n) * v).is_zero()


# ===========================================================================
# Chapter 1

def chapter_1():
    # p. 1: G_1 = Z/2 = <a> on M = Q^2 (swap), G_2 = Z/3 = <b> on N = Q^3 (cycle)
    A = matrix(QQ, [[0, 1], [1, 0]])
    B = matrix(QQ, [[0, 0, 1], [1, 0, 0], [0, 1, 0]])
    pairs = [(i, j) for i in range(2) for j in range(3)]

    def on_hom(i, j):
        # ((g_1 x g_2) f)(m) = g_2 f(g_1^-1 m), f a 3 x 2 matrix, vec by rows
        g1, g2 = A ** i, B ** j
        cols = []
        for k in range(6):
            f = matrix(QQ, 3, 2, [1 if t == k else 0 for t in range(6)])
            cols.append((g2 * f * g1.inverse()).list())
        return matrix(QQ, cols).transpose()

    def on_tensor(i, j):
        return (A ** i).tensor_product(B ** j)
    ok_hom = all(on_hom((i1 + i2) % 2, (j1 + j2) % 3) == on_hom(i1, j1) * on_hom(i2, j2)
                 for (i1, j1) in pairs for (i2, j2) in pairs)
    ok_ten = all(on_tensor((i1 + i2) % 2, (j1 + j2) % 3) == on_tensor(i1, j1) * on_tensor(i2, j2)
                 for (i1, j1) in pairs for (i2, j2) in pairs)
    check(ok_hom and ok_ten, 'p. 1: the formulas with g_i in G_i define actions of G_1 x G_2 '
          'on Hom(M, N) and M (x) N (G_1 = Z/2, G_2 = Z/3)')
    # diagonal: G = Z/3 on M = N = Q^3; Hom(M, N)^G = Hom_kG(M, N)
    ops = []
    for j in range(3):
        g = B ** j
        cols = []
        for k in range(9):
            f = matrix(QQ, 3, 3, [1 if t == k else 0 for t in range(9)])
            cols.append((g * f * g.inverse()).list())
        ops.append(matrix(QQ, cols).transpose())
    fixed = matrix(QQ, 0, 9)
    for op in ops:
        fixed = fixed.stack(op - 1)
    inv_dim = 9 - fixed.rank()
    comm = matrix(QQ, [(B * matrix(QQ, 3, 3, [1 if t == k else 0 for t in range(9)])
                        - matrix(QQ, 3, 3, [1 if t == k else 0 for t in range(9)]) * B).list()
                       for k in range(9)]).transpose()
    check(inv_dim == 9 - comm.rank() == 3,
          'p. 1: Hom(M, N)^G = Hom_kG(M, N) for the diagonal action (Z/3 on Q^3)')


# ===========================================================================
# Chapter 2

def zg_mult(q, coeffs):
    """the q x q integer matrix of multiplication by sum c_k g^k on ZG."""
    M = matrix(ZZ, q, q)
    for k, c in coeffs.items():
        for l in range(q):
            M[(k + l) % q, l] += c
    return M


def cyclic_resolution_maps(q):
    gm1 = zg_mult(q, {1 % q: 1, 0: -1}) if q > 1 else matrix(ZZ, 1, 1, [0])
    Tm = zg_mult(q, {k: 1 for k in range(q)})

    def d(n):
        return gm1 if n % 2 == 1 else Tm

    def s(n):
        S = matrix(ZZ, q, q)
        for k in range(q):
            if n % 2 == 0:
                for i in range(k):
                    S[i, k] = 1
            elif k == q - 1:
                S[0, k] = 1
        return S
    eta = matrix(ZZ, q, 1, [1] + [0] * (q - 1))
    eps = matrix(ZZ, 1, q, [1] * q)
    return d, s, eta, eps


def integral_cyclic_cohomology(q, Agen, top):
    """H^n(Z/q, M), M = Z^m with g acting by Agen, from Hom_G(X, M):
    M --(g-1)--> M --T--> M --(g-1)--> ... (p. 5)."""
    m = Agen.nrows()
    one = matrix.identity(ZZ, m)
    Tm = sum((Agen ** k for k in range(q)), matrix(ZZ, m, m))
    diffs = {n: (Agen - one if n % 2 == 0 else Tm) for n in range(top + 1)}
    C = ChainComplex(diffs, degree=1, base_ring=ZZ)
    return [C.homology(n) for n in range(top + 1)]


def section_2_1():
    for q in range(1, 9):
        d, s, eta, eps = cyclic_resolution_maps(q)
        I = matrix.identity(ZZ, q)
        ok = (eps * eta)[0, 0] == 1 and eta * eps + d(1) * s(0) == I and (eps * d(1)).is_zero()
        for n in range(1, 8):
            ok = ok and s(n - 1) * d(n) + d(n + 1) * s(n) == I and (d(n) * d(n + 1)).is_zero()
        check(ok, 'p. 5: the special resolution of Z/%d is a complex with the printed contracting '
              'homotopy (eps eta = Id, eta eps + d_1 s_0 = Id, s d + d s = Id)' % q)
    for q in range(2, 9):
        mods = {'Z': matrix(ZZ, [[1]]), 'ZG': zg_mult(q, {1: 1})}
        if q % 2 == 0:
            mods['Z sign'] = matrix(ZZ, [[-1]])
            mods['Z[G/<g^2>]'] = matrix(ZZ, [[0, 1], [1, 0]])
        if q % 3 == 0:
            mods['Z^2, order 3'] = matrix(ZZ, [[0, -1], [1, -1]])
        for name, A in mods.items():
            H = integral_cyclic_cohomology(q, A, 6)
            check(all(q * x == 0 for n in range(1, 7) for x in H[n].gens()),
                  'exc:cyclic-cohomology: |G| H^n(G, M) = 0 for n > 0 (G = Z/%d, M = %s)' % (q, name))
            if name == 'Z':
                check(all(H[n].invariants() == ((q,) if n % 2 == 0 else ()) for n in range(1, 7))
                      and H[0].invariants() == (0,),
                      'p. 28: H^n(Z/%d, Z) = Z/%d for n even > 0, 0 for n odd, Z for n = 0' % (q, q))
            if name == 'ZG':
                check(all(H[n].invariants() == () for n in range(1, 7)),
                      'H^n(Z/%d, ZG) = 0 for n > 0' % q)
        Cq = ChainComplex({n: matrix(QQ, [[0 if n % 2 == 0 else q]]) for n in range(7)},
                          degree=1, base_ring=QQ)
        check(all(Cq.homology(n).dimension() == 0 for n in range(1, 7)),
              'p. 29: H^n(Z/%d, Q) = 0 for n > 0' % q)

    # p. 13: when is the special resolution minimal?  kG = k[x]/(x^q - 1) is
    # commutative, J = (rad(x^q - 1)); minimal iff (g - 1) and T lie in J.
    def minimal(q, F):
        R = PolynomialRing(F, 'x')
        x = R.gen()
        f = x ** q - 1
        rad = R.one()
        for fac, _ in f.factor():
            rad *= fac
        T = sum(x ** k for k in range(q))
        return (x - 1) % rad == 0 and T % rad == 0
    ok = True
    for q in range(1, 13):
        for p in (2, 3, 5, 7):
            ok = ok and minimal(q, GF(p)) == (q > 1 and is_p_power(q, p))
        ok = ok and not minimal(q, QQ)
    check(ok, 'p. 13 (corrected): the special resolution of k for Z/q is minimal exactly when k '
          'has characteristic p and q > 1 is a power of p (q <= 12, p <= 7, and k = Q)')
    refuted(minimal(2, QQ) and minimal(6, GF(2)) and minimal(1, GF(2)),
            'p. 13 as printed: "minimal if k is a field" (fails for k = Q, q = 2; F_2, q = 6; q = 1)')


# --- the bar resolution (p. 8) as Z-linear combinations of g[x_1|...|x_n] ---

def bar_d(T, g, xs):
    out = {}

    def add(k, c):
        out[k] = out.get(k, 0) + c
    n = len(xs)
    if n == 0:
        return out
    add((T.m(g, xs[0]), xs[1:]), 1)
    for i in range(1, n):
        add((g, xs[:i - 1] + (T.m(xs[i - 1], xs[i]),) + xs[i + 1:]), (-1) ** i)
    add((g, xs[:-1]), (-1) ** n)
    return {k: c for k, c in out.items() if c}


def bar_d_lin(T, vec):
    """d of a Z-combination {(g, xs): c} of bar basis elements."""
    out = {}
    for (g, xs), c in vec.items():
        for k, c2 in bar_d(T, g, xs).items():
            out[k] = out.get(k, 0) + c * c2
    return {k: c for k, c in out.items() if c}


def section_2_3():
    for T in (gap_group('SymmetricGroup(3)', 'S_3'), abelian_group([3])):
        G = range(T.N)
        ok_dd = ok_h = ok_norm = True
        for n in range(0, 4):
            for xs in itertools.product(G, repeat=n):
                for g in G:
                    dx = bar_d(T, g, xs)
                    ok_dd = ok_dd and not bar_d_lin(T, dx)
                    # contracting homotopy: s(x[x_1..x_n]) = [x|x_1..x_n]
                    hs = bar_d(T, T.one, (g,) + xs)
                    sd = {}
                    for (gg, ys), c in dx.items():
                        k = (T.one, (gg,) + ys)
                        sd[k] = sd.get(k, 0) + c
                    tot = dict(hs)
                    for k, c in sd.items():
                        tot[k] = tot.get(k, 0) + c
                    if n == 0:      # d_1 s_0 + sigma eps = Id
                        tot[(T.one, ())] = tot.get((T.one, ()), 0) + 1
                    tot = {k: c for k, c in tot.items() if c}
                    ok_h = ok_h and tot == {(g, xs): 1}
                    if T.one in xs:
                        ok_norm = ok_norm and all(T.one in ys for (_, ys) in dx)
        check(ok_dd, 'p. 8: d d = 0 in the bar resolution of %s (degrees <= 3)' % T.name)
        check(ok_h, 'p. 8: d_1 s_0 + sigma eps = Id and d s + s d = Id '
              '(bar resolution of %s, degrees <= 3)' % T.name)
        check(ok_norm, 'p. 8: d_n(T_n) <= T_(n-1) for the normalized bar resolution of %s' % T.name)

    # the group U = M x G of a 2-cocycle (pp. 9-10) and exc:normalized-cocycles
    def extension_checks(T, q, act, f, label):
        """M = Z/q with g acting by m -> act[g] * m; f(x, y) in Z/q."""
        G = range(T.N)
        one = T.one
        ok_cocycle = all((act[x] * f(y, z) + f(x, T.m(y, z)) - f(T.m(x, y), z) - f(x, y)) % q == 0
                         for x in G for y in G for z in G)
        check(ok_cocycle, label + ': x f(y|z) + f(x|yz) = f(xy|z) + f(x|y)')

        def mul(u, v):
            (a, x), (b, y) = u, v
            return ((a + act[x] * b + f(x, y)) % q, T.m(x, y))
        U = [(a, x) for a in range(q) for x in G]
        assoc = all(mul(mul(u, v), w) == mul(u, mul(v, w)) for u in U for v in U for w in U)
        e = ((-f(one, one)) % q, one)
        ident = all(mul(e, u) == u and mul(u, e) == u for u in U)
        inverses = all(any(mul(u, v) == e for v in U) for u in U)
        check(assoc and ident and inverses,
              label + ': U is a group with identity (-f(1|1), 1) (p. 10)')

        def i(a):
            return ((a - f(one, one)) % q, one)
        hom_i = all(mul(i(a), i(b)) == i((a + b) % q) for a in range(q) for b in range(q))
        inj = len({i(a) for a in range(q)}) == q
        ker_p = {u for u in U if u[1] == one} == {i(a) for a in range(q)}
        hom_p = all(mul(u, v)[1] == T.m(u[1], v[1]) for u in U for v in U)
        check(hom_i and inj and ker_p and hom_p,
              label + ': i is a monomorphism, p an epimorphism, Ker p = Im i (p. 10)')

        def inv(u):
            return next(v for v in U if mul(u, v) == e)

        def u_(x):
            return (0, x)
        cocyc = all(i(f(x, y)) == mul(mul(u_(x), u_(y)), inv(u_(T.m(x, y)))) for x in G for y in G)
        action = all(i((act[x] * m) % q) == mul(mul(u_(x), i(m)), inv(u_(x))) for x in G for m in range(q))
        check(cocyc and action, label + ': i(f(x|y)) = u(x) u(y) u(xy)^-1 and '
              'i(xm) = u(x) i(m) u(x)^-1 (p. 10)')

        def g0(x):
            return f(one, x)

        def fn(x, y):     # f' = f - d^1 g, (d^1 g)(x|y) = x g(y) - g(xy) + g(x)
            return (f(x, y) - (act[x] * g0(y) - g0(T.m(x, y)) + g0(x))) % q
        check(all(fn(one, x) == 0 and fn(x, one) == 0 for x in G),
              label + ': exc:normalized-cocycles: f - d^1 g with g(x) = f(1|x) is normalized')
        return U, mul
    # G = Z/4, M = Z/2 trivial, f = carry + d(g0) with g0(1) != 0
    Z4 = abelian_group([4])
    rng = random.Random(5)
    g0v = [1] + [rng.randrange(2) for _ in range(3)]

    def f4(x, y):
        carry = 1 if x + y >= 4 else 0
        return (carry + g0v[y] - g0v[(x + y) % 4] + g0v[x]) % 2
    U, mul = extension_checks(Z4, 2, [1, 1, 1, 1], f4, 'G = Z/4, M = Z/2, f = carry + d(g)')
    orders = []
    for u in U:
        k, v = 1, u
        e = ((-f4(0, 0)) % 2, 0)
        while v != e:
            v, k = mul(v, u), k + 1
        orders.append(k)
    check(max(orders) == 8, 'the carry cocycle of Z/4 with values in Z/2 gives U = Z/8')
    # G = S_3 acting on Z/3 through the sign, f = d(g0) (non-normalized)
    S3 = gap_group('SymmetricGroup(3)', 'S_3')
    sign = [int(x.SignPerm()) % 3 for x in S3.elts]
    g1v = [rng.randrange(3) for _ in range(6)]

    def fs(x, y):
        return (sign[x] * g1v[y] - g1v[S3.m(x, y)] + g1v[x]) % 3
    check(fs(S3.one, S3.one) != 0, 'the cocycle used for S_3 is not normalized')
    extension_checks(S3, 3, sign, fs, 'G = S_3, M = Z/3 (sign), f = d(g)')

    # exc:splittings: h : G -> U (as corrected) with p h = Id
    def splittings(q, act):
        """G = Z/2 = {0, 1} acting on M = Z/q by act; U = M x| G (f = 0)."""
        def mul(u, v):
            return ((u[0] + act[u[1]] * v[0]) % q, (u[1] + v[1]) % 2)
        h0 = {0: (0, 0), 1: (0, 1)}
        hs = []
        for a in range(q):
            h = {0: (0, 0), 1: (a, 1)}
            if all(mul(h[x], h[y]) == h[(x + y) % 2] for x in range(2) for y in range(2)):
                hs.append(h)
        ders = []
        for h in hs:
            # h(x) = i(g(x)) h_0(x): i(a) = (a, 0)
            gfun = {x: next(a for a in range(q) if mul((a, 0), h0[x]) == h[x]) for x in range(2)}
            ders.append(all(gfun[(x + y) % 2] == (gfun[x] + act[x] * gfun[y]) % q
                            for x in range(2) for y in range(2)))
        nder = sum(1 for a in range(q) if (a + act[1] * a) % q == 0)
        ninner = len({((act[1] - 1) * m) % q for m in range(q)})

        def conj(h, m):
            inv = (-m) % q
            return {x: mul(mul((m, 0), h[x]), (inv, 0)) for x in range(2)}
        classes = []
        for h in hs:
            if not any(any(conj(h, m) == c for m in range(q)) for c in classes):
                classes.append(h)
        return len(hs), all(ders), nder, len(classes), nder // ninner
    n_split, all_der, nder, ncls, h1 = splittings(3, [1, 2])
    check(n_split == nder == 3 and all_der and ncls == h1 == 1,
          'exc:splittings (h : G -> U): the 3 splittings of S_3 -> Z/2 are i(g(x)) h_0(x) with g a '
          'derivation, one class = |H^1(Z/2, Z/3_sign)| = 1')
    n_split, all_der, nder, ncls, h1 = splittings(2, [1, 1])
    check(n_split == nder == 2 and all_der and ncls == h1 == 2,
          'exc:splittings: Z/2 x Z/2 -> Z/2 has 2 splittings in 2 classes = |H^1(Z/2, Z/2)|')


def golod_shafarevich_data(T, p):
    """d_j, e_j, d, r for the proof of th:golod-shafarevich."""
    F, N = GF(p), T.N
    one = T.one

    def lmul(g, v):
        w = np.zeros_like(v)
        w[T.mul[g]] = v
        return w
    # powers of the augmentation ideal
    I_rows = []
    for g in range(N):
        if g != one:
            v = np.zeros(N, dtype=np.int64)
            v[g], v[one] = 1, p - 1
            I_rows.append(v)
    powers = [matrix.identity(F, N)]
    cur, _ = echelon_rows(F, I_rows)
    while cur.nrows():
        powers.append(cur)
        rows = []
        for v in cur.rows():
            vv = np.array([int(x) for x in v], dtype=np.int64)
            for g in T.gens:
                rows.append((lmul(g, vv) - vv) % p)
        cur, _ = echelon_rows(F, rows)
    powers.append(matrix(F, 0, N))
    dj = [powers[j].nrows() - powers[j + 1].nrows() for j in range(len(powers) - 1)]
    mg = [T.elts.Position(x) - 1 for x in T.gap.MinimalGeneratingSet()] if hasattr(T, 'gap') else T.gens
    mg = [int(x) for x in mg]
    d = len(mg)
    # f : P = (kG)^d -> I, g e_i -> g (g_i - 1)
    rows = []
    for i in range(d):
        for g in range(N):
            v = np.zeros(N, dtype=np.int64)
            v[T.m(g, mg[i])] += 1
            v[g] -= 1
            rows.append(v % p)
    fmat = matrix(F, rows)
    check_surj = fmat.rank() == N - 1
    Kb = fmat.left_kernel().basis_matrix()
    kdim = Kb.nrows()

    def inter_dim(j):
        """dim (K cap I^j P) = dim K + dim I^j P - dim (K + I^j P)."""
        B = powers[j]
        if B.nrows() == 0:
            return 0
        W = matrix.block_diagonal([B] * d) if d > 1 else B
        return kdim + W.nrows() - Kb.stack(W).rank()
    inter = [inter_dim(j) for j in range(len(powers))]
    ej = [inter[j] - inter[j + 1] for j in range(len(powers) - 1)]
    # r = dim K / I K
    IK = []
    for v in Kb.rows():
        vv = np.array([int(x) for x in v], dtype=np.int64).reshape(d, N)
        for g in T.gens:
            w = np.zeros_like(vv)
            w[:, T.mul[g]] = vv
            IK.append(((w - vv) % p).reshape(-1))
    r = kdim - (matrix(F, IK).rank() if IK else 0)
    return dict(dj=dj, ej=ej, d=d, r=r, surj=check_surj, Kdim=kdim, K_in_IP=inter[1] == kdim)


def section_2_4():
    Rt = PolynomialRing(ZZ, 't')
    t = Rt.gen()
    cases = [(2, n) for n in range(1, 6)] + [(3, n) for n in range(1, 5)] + \
            [(5, n) for n in range(1, 4)] + [(7, n) for n in range(1, 3)]
    total = 0
    for p, n in cases:
        for i in range(1, int(gap('NrSmallGroups(%d)' % p ** n)) + 1):
            T = gap_group('SmallGroup(%d, %d)' % (p ** n, i))
            D = golod_shafarevich_data(T, p)
            d, r, dj, ej = D['d'], D['r'], D['dj'], D['ej']
            mult = T.gap.AbelianInvariantsMultiplier()
            ok = D['surj'] and D['K_in_IP'] and ej[0] == 0 and dj[0] == 1 and dj[1] == d
            L = len(dj)
            ok = ok and all(ej[j] + (dj[j + 1] if j + 1 < L else 0) == d * dj[j] for j in range(L))
            ok = ok and sum(ej) == D['Kdim']
            et = sum(ej[j] * t ** j for j in range(L))
            dt = sum(dj[j] * t ** j for j in range(L))
            ok = ok and t * et == (d * t - 1) * dt + 1
            ok = ok and all(r * sum(dj[:j]) >= sum(ej[:j + 1]) for j in range(1, L + 1))
            ok = ok and r >= d and 4 * r > d * d
            ok = ok and d == len(T.gap.AbelianInvariants()) and r == d + len(mult)
            check(ok, 'th:golod-shafarevich and its proof (pp. 14-15) for SmallGroup(%d, %d): '
                  'd = %d, r = %d' % (p ** n, i, d, r))
            total += 1
    check(total == 1 + 2 + 5 + 14 + 51 + 1 + 2 + 5 + 15 + 1 + 2 + 5 + 1 + 2,
          'th:golod-shafarevich: all %d groups of the listed orders were checked' % total)
    # orders 64 and 243 through GAP alone: r = d + d(M(G)) > d^2/4
    ok = gap('ForAll([1..NrSmallGroups(64)], i -> 4 * (Length(AbelianInvariants(SmallGroup(64, i)))'
             ' + Length(AbelianInvariantsMultiplier(SmallGroup(64, i)))) > '
             'Length(AbelianInvariants(SmallGroup(64, i)))^2)')
    check(ok, 'th:golod-shafarevich for all 267 groups of order 64 (GAP: r = d + d(M(G)))')
    ok = gap('ForAll([1..NrSmallGroups(243)], i -> 4 * (Length(AbelianInvariants(SmallGroup(243, i)))'
             ' + Length(AbelianInvariantsMultiplier(SmallGroup(243, i)))) > '
             'Length(AbelianInvariants(SmallGroup(243, i)))^2)')
    check(ok, 'th:golod-shafarevich for all 67 groups of order 243 (GAP: r = d + d(M(G)))')
    refuted(4 * 0 > 0 ** 2, 'th:golod-shafarevich as printed for the trivial group: r > d^2/4 '
            'with d = r = 0 (hence "non-trivial")')

    # exc:minimal-resolution-cohomology (a): H^n(G, F_p) != 0
    for order, p in ((8, 2), (9, 3), (16, 2), (27, 3)):
        for i in range(1, int(gap('NrSmallGroups(%d)' % order)) + 1):
            T = gap_group('SmallGroup(%d, %d)' % (order, i))
            R = Resolution(T, p, 4)
            zero_d = all(R.coboundary(n).is_zero() for n in range(1, 6))
            check(zero_d and all(x > 0 for x in R.r[:5]),
                  'exc:minimal-resolution-cohomology (a): the minimal resolution of SmallGroup(%d, %d) '
                  'has zero differentials on Hom(P, F_p), so dim H^n = rank P_n > 0 (n <= 4)' % (order, i))
    # (b): M free iff H^n(G, M) = 0 for one n > 0 (G = Z/4, Z/2 x Z/2 over F_2)
    Z4 = abelian_group([4])
    for size in range(1, 5):        # J_size = F_2[x]/(x^size), g = 1 + x
        rho = []
        for a in range(4):
            A = np.zeros((size, size), dtype=np.int64)
            # (1 + x)^a on the basis 1, x, ..., x^(size-1)
            for col in range(size):
                for k in range(a + 1):
                    if col + k < size:
                        A[col + k, col] += comb(a, k)
            rho.append(A % 2)
        dims = cohomology_dims(Z4, 2, 4, rho)
        check(any(x == 0 for x in dims[1:]) == (size == 4),
              'exc:minimal-resolution-cohomology (b): H^n(Z/4, J_%d) = 0 for some 0 < n <= 4 iff '
              'J_%d is free (dims %s)' % (size, size, dims))
    V4 = abelian_group([2, 2])
    regular = perm_module(V4, 2, [[int(V4.mul[g, x]) for x in range(4)] for g in range(4)])
    trivial = [np.eye(1, dtype=np.int64) for _ in range(4)]
    coset = perm_module(V4, 2, [[(x + V4.elts_tuples[g][0]) % 2 for x in range(2)] for g in range(4)])
    for name, rho, free in (('F_2 V_4', regular, True), ('F_2', trivial, False),
                            ('F_2[V_4/<b>]', coset, False)):
        dims = cohomology_dims(V4, 2, 4, rho)
        check(any(x == 0 for x in dims[1:]) == free,
              'exc:minimal-resolution-cohomology (b): Z/2 x Z/2, M = %s, dims %s' % (name, dims))


def section_2_5():
    for p, d, top in ((2, 1, 5), (2, 2, 5), (2, 3, 5), (3, 2, 5), (5, 2, 4)):
        T = abelian_group([p] * d)
        dims = cohomology_dims(T, p, top)
        check(dims == [binomial(n + d - 1, d - 1) for n in range(top + 1)],
              'exc:poincare-series: h_G(t) = 1/(1 - t)^%d for (Z/%d)^%d (n <= %d)' % (d, p, d, top))


# ===========================================================================
# Chapter 3

def section_3_2():
    # --- the Alexander-Whitney map on the bar resolution (p. 25) ---
    for T in (gap_group('SymmetricGroup(3)', 'S_3'), abelian_group([3])):
        G = range(T.N)

        def D(g, xs, start):
            out = {}
            n = len(xs)
            for r in range(start, n + 1):
                h = T.prod(g, *xs[:r])
                k = ((g, xs[:r]), (h, xs[r:]))
                out[k] = out.get(k, 0) + 1
            return out

        def d_tensor(vec):
            out = {}
            for ((g, a), (h, b)), c in vec.items():
                for k, c2 in bar_d(T, g, a).items():
                    kk = (k, (h, b))
                    out[kk] = out.get(kk, 0) + c * c2
                for k, c2 in bar_d(T, h, b).items():
                    kk = ((g, a), k)
                    out[kk] = out.get(kk, 0) + c * c2 * (-1) ** len(a)
            return {k: c for k, c in out.items() if c}

        def D_of(vec, start):
            out = {}
            for (g, xs), c in vec.items():
                for k, c2 in D(g, xs, start).items():
                    out[k] = out.get(k, 0) + c * c2
            return {k: c for k, c in out.items() if c}
        ok, ok_eq = True, True
        for n in range(0, 4):
            for xs in itertools.product(G, repeat=n):
                for g in G:
                    ok = ok and d_tensor(D(g, xs, 0)) == D_of(bar_d(T, g, xs), 0)
                    # equivariance D(g x) = (g x g) D(x)
                    Dx = D(T.one, xs, 0)
                    moved = {((T.m(g, a), aa), (T.m(g, b), bb)): c for ((a, aa), (b, bb)), c in Dx.items()}
                    ok_eq = ok_eq and moved == D(g, xs, 0)
        aug = sum(c for ((g, a), (h, b)), c in D(T.one, (), 0).items() if not a and not b)
        check(ok and ok_eq and aug == 1,
              'p. 25 (corrected, sum from r = 0): the Alexander-Whitney map is a chain map '
              'X -> X (x) X with D(gx) = (g x g) D(x) and (eps x eps) D = eps (%s, degrees <= 3)' % T.name)
        x = next(g for g in G if g != T.one)
        bad = d_tensor(D(T.one, (x,), 1)) != D_of(bar_d(T, T.one, (x,)), 1)
        refuted(not bad and D(T.one, (), 1) != {},
                'p. 25 as printed (sum from r = 1): D[] = 0 and d D[x] != D d[x] (%s)' % T.name)

    # cup products of (unnormalized) bar cochains: identity and Leibniz rule (p. 21)
    for T, R in ((abelian_group([3]), ZZ), (gap_group('SymmetricGroup(3)', 'S_3'), ZZ)):
        B = BarCochains(T, R, 4, normalized=False)
        rng = random.Random(11)
        ok = True
        for p_, q_ in ((0, 1), (1, 1), (1, 2), (2, 1), (0, 3), (2, 2), (1, 3), (3, 0)):
            if p_ + q_ + 1 > 4:
                continue
            f = vector(R, [rng.randrange(-3, 4) for _ in B.tup[p_]])
            g = vector(R, [rng.randrange(-3, 4) for _ in B.tup[q_]])
            lhs = B.d(p_ + q_) * B.cup(p_, f, q_, g)
            rhs = B.cup(p_ + 1, B.d(p_) * f, q_, g) + (-1) ** p_ * B.cup(p_, f, q_ + 1, B.d(q_) * g)
            ok = ok and lhs == rhs
        one0 = vector(R, [1])
        g = vector(R, [rng.randrange(-3, 4) for _ in B.tup[2]])
        check(ok and B.cup(0, one0, 2, g) == g and B.cup(2, g, 0, one0) == g,
              'p. 21, p. 25: on bar cochains d(fg) = (df) g + (-1)^p f dg and 1 g = g 1 = g (%s, '
              'integral cochains, total degree <= 3)' % T.name)
    V4 = abelian_group([2, 2])
    B = BarCochains(V4, GF(2), 3)
    e1 = B.vec(1, lambda t: V4.elts_tuples[t[0]][0])
    e2 = B.vec(1, lambda t: V4.elts_tuples[t[0]][1])
    c12, c21 = B.cup(1, e1, 1, e2), B.cup(1, e2, 1, e1)
    check(c12 != c21 and B.is_coboundary(2, c12 - c21),
          'p. 25: the cup product of bar cochains is commutative only up to a coboundary '
          '(eta_1 eta_2 and eta_2 eta_1 for Z/2 x Z/2)')

    # --- the diagonal of the cyclic resolution (p. 25) ---
    for m in range(1, 8):
        def dX(n, i):
            if n == 0:
                return {}
            if n % 2 == 1:
                return {(n - 1, (i + 1) % m): 1, (n - 1, i): -1} if m > 1 else {}
            out = {}
            for k in range(m):
                out[(n - 1, (i + k) % m)] = out.get((n - 1, (i + k) % m), 0) + 1
            return out

        def Dgen(n):
            out = {}
            for r in range(n + 1):
                s = n - r
                if r % 2 == 0:
                    terms = [(0, 0)]
                elif s % 2 == 0:
                    terms = [(0, 1 % m)]
                else:
                    terms = [(i, j) for j in range(m) for i in range(j)]
                for i, j in terms:
                    out[(r, s, i, j)] = out.get((r, s, i, j), 0) + 1
            return out

        def shift(vec, k):
            return {(r, s, (i + k) % m, (j + k) % m): c for (r, s, i, j), c in vec.items()}

        def dT(vec):
            out = {}
            for (r, s, i, j), c in vec.items():
                for (r2, i2), c2 in dX(r, i).items():
                    out[(r2, s, i2, j)] = out.get((r2, s, i2, j), 0) + c * c2
                for (s2, j2), c2 in dX(s, j).items():
                    out[(r, s2, i, j2)] = out.get((r, s2, i, j2), 0) + c * c2 * (-1) ** r
            return {k: c for k, c in out.items() if c}
        ok = Dgen(0) == {(0, 0, 0, 0): 1}
        for n in range(1, 9):
            rhs = {}
            for (_, i), c in dX(n, 0).items():
                for k, c2 in shift(Dgen(n - 1), i).items():
                    rhs[k] = rhs.get(k, 0) + c * c2
            rhs = {k: c for k, c in rhs.items() if c}
            ok = ok and dT(Dgen(n)) == rhs
        coeff_ok = all(sum(c for (r_, s_, i, j), c in Dgen(r + s).items() if r_ == r) ==
                       (m * (m - 1) // 2 if r % 2 and s % 2 else 1)
                       for r in range(5) for s in range(5))
        check(ok and coeff_ok, 'p. 25: D = sum D_(r,s) is a diagonal for the special resolution of '
              'Z/%d (degrees <= 8); trivial-action products a b, resp. m(m-1)/2 a b (p. 26)' % m)

    # --- the ring H^*(Z/m, F_p) in degrees <= 4 on bar cochains (p. 26) ---
    for m, p in ((2, 2), (3, 3), (4, 2), (6, 2), (6, 3), (8, 2), (9, 3)):
        T = abelian_group([m])
        B = BarCochains(T, GF(p), 4)
        eta = B.vec(1, lambda t: t[0] % p)
        xi = B.vec(2, lambda t: 1 if t[0] + t[1] >= m else 0)
        c = 0
        mm = m
        while mm % p == 0:
            mm //= p
            c += 1
        ok = B.is_cocycle(1, eta) and B.is_cocycle(2, xi)
        e2 = B.cup(1, eta, 1, eta)
        ok = ok and not B.is_coboundary(1, eta) and not B.is_coboundary(2, xi)
        if p == 2 and c == 1:
            ok = ok and not B.is_coboundary(2, e2) and B.is_coboundary(2, e2 - xi)
        else:
            ok = ok and B.is_coboundary(2, e2)
        ok = ok and not B.is_coboundary(3, B.cup(1, eta, 2, xi)) and \
            not B.is_coboundary(4, B.cup(2, xi, 2, xi))
        check(ok, 'p. 26: H^*(Z/%d, F_%d) in degrees <= 4 (bar cochains): eta^2 %s, xi, eta xi, xi^2 != 0'
              % (m, p, '= xi' if (p == 2 and c == 1) else '= 0'))


def primary(invariants):
    """the prime power invariants of a finite abelian group (0 = Z kept)."""
    out = []
    for n in invariants:
        n = int(n)
        if n == 0:
            out.append(0)
        else:
            out.extend(int(q ** e) for q, e in ZZ(n).factor())
    return sorted(out)


def section_3_3():
    # the Example (pp. 28-29): delta(eta) = xi, p xi = d(a -> a), xi^2 != 0
    for p in (2, 3, 5):
        T = abelian_group([p])
        B = BarCochains(T, ZZ, 4)
        lift = B.vec(1, lambda t: t[0])                       # eta lifted to Z
        xi = B.vec(2, lambda t: 1 if t[0] + t[1] >= p else 0)
        check(B.d(1) * lift == p * xi,
              'p. 28: the Bockstein of eta (a -> a mod p) is the carry cocycle xi, p xi = d(lift) (Z/%d)' % p)
        Bp = BarCochains(T, GF(p), 4)
        xip = Bp.vec(2, lambda t: 1 if t[0] + t[1] >= p else 0)
        check(not Bp.is_coboundary(2, xip) and not Bp.is_coboundary(4, Bp.cup(2, xip, 2, xip)),
              'p. 29: xi and xi^2 are not coboundaries mod %d, hence xi = beta(eta) and xi^2 '
              'generate H^2(Z/%d, Z) and H^4(Z/%d, Z) = Z/%d' % (p, p, p, p))
        check(B.d(3) * B.cup(1, lift, 2, xi) == p * B.cup(2, xi, 2, xi),
              'p. 29: p xi^2 = d(lift xi) over Z (Z/%d)' % p)
    # H^2(G, Z) = Hom(G, Q/Z) (p. 29, exc:h2-hom-qz)
    groups = [('CyclicGroup(4)', 'Z/4'), ('ElementaryAbelianGroup(4)', 'Z/2 x Z/2'),
              ('CyclicGroup(6)', 'Z/6'), ('SymmetricGroup(3)', 'S_3'),
              ('DihedralGroup(8)', 'D_8'), ('QuaternionGroup(8)', 'Q_8'),
              ('AlternatingGroup(4)', 'A_4')]
    for src, name in groups:
        T = gap_group(src, name)
        B = BarCochains(T, ZZ, 3)
        C = ChainComplex({0: B.d(0).dense_matrix(), 1: B.d(1).dense_matrix(),
                          2: B.d(2).dense_matrix()}, degree=1, base_ring=ZZ)
        H2 = primary(C.homology(2).invariants())
        Gab = primary(int(x) for x in T.gap.AbelianInvariants())
        check(H2 == Gab, 'p. 29: H^2(%s, Z) = Hom(G, Q/Z) has primary invariants %s = those of G/G\''
              % (name, Gab))


def section_3_4():
    X, Y = PolynomialRing(ZZ, 'X,Y').gens()
    for p in prime_range(14):
        Phi = sum(ZZ(binomial(p, i) // p) * X ** i * Y ** (p - i) for i in range(1, p))
        check(p * Phi == (X + Y) ** p - X ** p - Y ** p,
              'p. 30: Phi(X, Y) = ((X + Y)^p - X^p - Y^p)/p (p = %d)' % p)
        R = PolynomialRing(GF(p), 'x,y,z,a')
        x, y, z, a = R.gens()

        def Ph(u, v):
            return sum(GF(p)(binomial(p, i) // p) * u ** i * v ** (p - i) for i in range(1, p))
        check(Ph(x, y) == Ph(y, x) and Ph(x, y) + Ph(x + y, z) == Ph(y, z) + Ph(x, y + z)
              and Ph(x, 0) == 0 and Ph(a * x, a * y) == a ** p * Ph(x, y),
              'p. 30: W_2(k) is an abelian group (Phi symmetric 2-cocycle, (0, 0) a zero) and '
              'Phi(aX, aY) = a^p Phi(X, Y) (Delta(a alpha) = a^p Delta(alpha), p. 31), p = %d' % p)
    for p in (2, 3, 5, 7):
        F = GF(p)

        def add(u, v):
            return (u[0] + v[0], u[1] + v[1] - sum(F(binomial(p, i) // p) * u[0] ** i * v[0] ** (p - i)
                                                     for i in range(1, p)))
        mult = [(F(0), F(0))]
        for n in range(1, p * p + 1):
            mult.append(add(mult[-1], (F(1), F(0))))
        check(len(set(mult[:p * p])) == p * p and mult[p * p] == (0, 0) and mult[p] == (0, 1)
              and all(mult[n][0] == n % p for n in range(p * p)),
              'exc:witt-vectors: W_2(F_%d) = Z/%d^2 through n -> n(1, 0), with p(1, 0) = (0, 1), '
              'so the ladder of p. 31 commutes' % (p, p))
    for q, p in ((4, 2), (9, 3)):
        F = GF(q, 'w')
        els = list(F)

        def add(u, v):
            return (u[0] + v[0], u[1] + v[1] - sum(F(binomial(p, i) // p) * u[0] ** i * v[0] ** (p - i)
                                                     for i in range(1, p)))
        W = [(u, v) for u in els for v in els]
        assoc = all(add(add(s, t), w) == add(s, add(t, w)) for s in W for t in W[:12] for w in W[:12])
        comm = all(add(s, t) == add(t, s) for s in W for t in W)
        expo = all(_mult(add, s, p * p) == (0, 0) for s in W) and any(_mult(add, s, p) != (0, 0) for s in W)
        exact = all(add((0, s), (0, t)) == (0, s + t) for s in els for t in els) and \
            all(add(s, t)[0] == s[0] + t[0] for s in W for t in W)
        check(assoc and comm and expo and exact,
              'p. 30: W_2(GF(%d)) is an abelian group of exponent %d^2 and 0 -> k -> W_2(k) -> k -> 0 '
              'is exact' % (q, p))


def _mult(add, s, n):
    out = (s[0] * 0, s[0] * 0)
    for _ in range(n):
        out = add(out, s)
    return out


def section_3_5():
    T = abelian_group([2, 2])
    B = BarCochains(T, GF(2), 4)
    e = [B.vec(1, lambda t, i=i: T.elts_tuples[t[0]][i]) for i in range(2)]
    ok = True
    for n in range(1, 5):
        mons = []
        for a in range(n + 1):
            v = None
            for k in range(n):
                f = e[0] if k < a else e[1]
                v = f if v is None else B.cup(k, v, 1, f)
            mons.append(v)
        ok = ok and B.independent_mod_coboundaries(n, mons)
    check(ok, 'p. 33: H^n((Z/2)^2, F_2), n <= 4, has the basis eta_1^a eta_2^b (polynomial ring, '
          'dimensions from exc:poincare-series)')
    T = abelian_group([3, 3])
    B = BarCochains(T, GF(3), 4)
    eta = [B.vec(1, lambda t, i=i: T.elts_tuples[t[0]][i]) for i in range(2)]
    xi = [B.vec(2, lambda t, i=i: 1 if T.elts_tuples[t[0]][i] + T.elts_tuples[t[1]][i] >= 3 else 0)
          for i in range(2)]
    lifts = [vector(ZZ, list(v)) for v in eta]
    Bz = BarCochains(T, ZZ, 2)
    check(all(Bz.d(1) * lifts[i] == 3 * vector(ZZ, list(xi[i])) for i in range(2)),
          'p. 33: xi_i = delta(eta_i) is the carry cocycle of the i-th factor ((Z/3)^2)')
    ok = all(B.is_coboundary(2, B.cup(1, eta[i], 1, eta[i])) for i in range(2))
    ok = ok and B.is_coboundary(2, B.cup(1, eta[0], 1, eta[1]) + B.cup(1, eta[1], 1, eta[0]))
    e12 = B.cup(1, eta[0], 1, eta[1])
    deg2 = [e12, xi[0], xi[1]]
    deg3 = [B.cup(1, eta[i], 2, xi[j]) for i in range(2) for j in range(2)]
    deg4 = [B.cup(2, xi[0], 2, xi[0]), B.cup(2, xi[0], 2, xi[1]), B.cup(2, xi[1], 2, xi[1]),
            B.cup(2, e12, 2, xi[0]), B.cup(2, e12, 2, xi[1])]
    ok = ok and B.independent_mod_coboundaries(2, deg2) and B.independent_mod_coboundaries(3, deg3) \
        and B.independent_mod_coboundaries(4, deg4)
    check(ok, 'p. 33: H^*((Z/3)^2, F_3) = Lambda(eta_1, eta_2) (x) F_3[xi_1, xi_2] in degrees <= 4 '
          '(eta_i^2 = 0, eta_1 eta_2 = -eta_2 eta_1, monomial bases of dimensions 3, 4, 5)')


# ===========================================================================
# Chapter 4

def chapter_4():
    # exc:conjugation-isomorphism (a), as corrected: f(phi(h') a) = h' f(a)
    # A = the left permutation module of S_3 on its 3 points: g . i = i^(g^-1)
    # in GAP's right action notation, so that (gh) . i = g . (h . i)
    S3 = gap_group('SymmetricGroup(3)', 'S_3')
    act = [[int(libgap.OnPoints(i + 1, S3.elts[S3.inv[g]])) - 1 for i in range(3)] for g in range(6)]
    check(all(act[S3.m(g, h)][i] == act[g][act[h][i]] for g in range(6) for h in range(6) for i in range(3)),
          'S_3 acts on the left on 3 points (the module A = Q^3 below)')
    H = [h for h in range(6) if act[h][2] == 2]           # the stabilizer of the point 3
    ok = True
    for g in range(6):
        gHg = {S3.prod(g, h, S3.inv[g]) for h in H}
        for hp in gHg:
            phi = S3.prod(S3.inv[g], hp, g)
            ok = ok and phi in H
            for a in range(3):
                ok = ok and act[g][act[phi][a]] == act[hp][act[g][a]]
    check(ok, 'exc:conjugation-isomorphism (a) (corrected): f(phi(h\') a) = h\' f(a) with '
          'phi(h\') = g^-1 h\' g in H, f(a) = g a (S_3 on Q^3, H a point stabilizer, all g, h\', a)')

    # th:stable-sylow: H^n(G, F_p) = H^n(P, F_p)^N for abelian Sylow P
    def invariant_dims(src, p, top):
        """dim H^n(P, F_p)^N from the action of N = N_G(P) on P, written out:
        P cyclic of order p (p odd): eta xi^i, xi^i scaled by a^-(i+1), a^-i;
        P elementary abelian 2-group: N acts on F_2[x_1, ..., x_r] through the
        contragredient action on H^1 = Hom(P, F_2)."""
        G = gap(src)
        P = G.SylowSubgroup(p)
        N = G.Normalizer(P)
        if p > 2:
            assert P.IsCyclic() and P.Size() == p
            x = P.MinimalGeneratingSet()[0]
            A = set()
            for n_ in N.GeneratorsOfGroup():
                y = x ** n_
                A.add(next(a for a in range(1, p) if x ** a == y))
            # the subgroup of (Z/p)^* generated by A
            sub = {1}
            while True:
                new = {(s * a) % p for s in sub for a in A} | sub
                if new == sub:
                    break
                sub = new
            out = []
            for n in range(top + 1):
                e = n // 2 if n % 2 == 0 else n // 2 + 1
                out.append(1 if all(pow(a, e, p) == 1 for a in sub) else 0)
            return out
        assert P.IsElementaryAbelian()
        gens = P.MinimalGeneratingSet()
        r = len(gens)
        elts = list(P.AsSSortedList())

        def coords(y):
            for v in itertools.product(range(2), repeat=r):
                w = P.Identity()
                for vi, gi in zip(v, gens):
                    if vi:
                        w = w * gi
                if w == y:
                    return v
        mats = []
        for n_ in N.GeneratorsOfGroup():
            # c(x) = n^-1 x n on P with matrix C (columns: images of the basis);
            # n^*(x_i) = x_i o c = sum_j C[i, j] x_j on the dual basis x_i of H^1
            mats.append(matrix(GF(2), r, r, lambda i, j: coords(gens[j] ** n_)[i]))
        del elts
        Rp = PolynomialRing(GF(2), r, 'x')
        xs = Rp.gens()
        out = []
        for n in range(top + 1):
            mons = [Rp.monomial(*e) for e in itertools.product(range(n + 1), repeat=r) if sum(e) == n]
            ix = {mm: i for i, mm in enumerate(mons)}
            rows = []
            for Mx in mats:
                img = [sum(Mx[i, j] * xs[j] for j in range(r)) for i in range(r)]
                Op = matrix(GF(2), len(mons), len(mons))
                for c, mm in enumerate(mons):
                    val = mm(*img)
                    for coef, mon in zip(val.coefficients(), val.monomials()):
                        Op[ix[mon], c] += coef
                rows.append(Op - 1)
            S = rows[0]
            for Op in rows[1:]:
                S = S.stack(Op)
            out.append(len(mons) - S.rank())
        return out
    cases = [('SymmetricGroup(3)', 'S_3', 3, 8), ('SymmetricGroup(4)', 'S_4', 3, 8),
             ('AlternatingGroup(4)', 'A_4', 2, 6), ('AlternatingGroup(5)', 'A_5', 2, 6),
             ('AlternatingGroup(5)', 'A_5', 3, 8), ('AlternatingGroup(5)', 'A_5', 5, 8),
             ('SymmetricGroup(5)', 'S_5', 5, 8), ('DirectProduct(CyclicGroup(IsPermGroup, 2), '
                                                  'SymmetricGroup(3))', 'Z/2 x S_3', 2, 5)]
    res_dims = {}
    for src, name, p, top in cases:
        T = gap_group(src, name)
        dims = cohomology_dims(T, p, top)
        res_dims[(name, p)] = dims
        check(dims == invariant_dims(src, p, top),
              'th:stable-sylow: dim H^n(%s, F_%d) = dim H^n(P, F_%d)^N for n <= %d (%s)' % (name, p, p, top, dims))
    for name, p in (('S_3', 3), ('S_5', 5)):
        dims = res_dims[(name, p)]
        check(all((dims[n] != 0) == (n == 0 or n % (2 * (p - 1)) in (0, 2 * (p - 1) - 1))
                  for n in range(len(dims))),
              'exc:symmetric-sylow: H^n(%s, F_%d) != 0 exactly for n = 0, -1 mod %d, i.e. '
              'H^*(S_p, Z; p) = Z[eta^(p-1)]' % (name, p, 2 * (p - 1)))
    for p in (3, 5, 7):
        ok = gap('function(p) local G, P, N; G := SymmetricGroup(p); P := SylowSubgroup(G, p); '
                 'N := Normalizer(G, P); return IsCyclic(N / P) and Size(N / P) = p - 1 and '
                 'Size(Centralizer(N, P)) = p; end')(p)
        check(ok, 'exc:symmetric-sylow: N_(S_%d)(P)/P = (Z/%d)^* acting faithfully on P' % (p, p))
    # the hypothesis "M trivial": G = Z/2 x S_3, M = the 2-dim simple F_2 S_3-module
    src = 'DirectProduct(CyclicGroup(IsPermGroup, 2), SymmetricGroup(3))'
    T = gap_group(src, 'Z/2 x S_3')
    Ggap = T.gap
    hom = Ggap.Projection(2)
    S3g = gap('SymmetricGroup(3)')
    # the simple module: S_3 on {v in F_2^3 : sum v = 0}, basis e1 + e2, e2 + e3
    def mat_of(s):
        img = [int(libgap.OnPoints(i + 1, s)) - 1 for i in range(3)]
        cols = []
        for v in ((1, 1, 0), (0, 1, 1)):
            w = [0, 0, 0]
            for i in range(3):
                if v[i]:
                    w[img[i]] ^= 1
            # coordinates of w in the basis (1,1,0), (0,1,1): w = a(1,1,0) + b(0,1,1)
            a = w[0]
            b = w[2]
            cols.append((a, b))
        return np.array(cols, dtype=np.int64).T
    # GAP permutations act on the right; g -> (matrix of g^-1) is a left module
    rho = [mat_of(libgap.Image(hom, T.elts[T.inv[g]])) for g in range(T.N)]
    del S3g
    check(all(np.array_equal(rho[T.m(a, b)], (rho[a] @ rho[b]) % 2) for a in range(T.N) for b in range(T.N)),
          'the 2-dimensional simple module of S_3, inflated to Z/2 x S_3, is a left module')
    dG = cohomology_dims(T, 2, 4, rho)
    P = Ggap.SylowSubgroup(2)
    TP = gap_group(P, 'P')
    rhoP = [mat_of(libgap.Image(hom, TP.elts[TP.inv[g]])) for g in range(TP.N)]
    dP = cohomology_dims(TP, 2, 4, rhoP)
    N = Ggap.Normalizer(P)
    check(int(N.Size()) == 4 and all(x == 0 for x in dG) and all(x > 0 for x in dP[1:]),
          'p. 42 (after th:stable-sylow): for G = Z/2 x S_3, N = P, M the 2-dim simple module, '
          'H^n(G, M) = 0 but H^n(P, M)^N = H^n(P, M) != 0 (n <= 4): M trivial is needed')


# ===========================================================================
# Chapter 5

def compose(a, b):
    """(a o b)(z) = a(b(z)) for permutations as tuples."""
    return tuple(a[b[z]] for z in range(len(b)))


def wreath_elements(S_perms, H_perms, nX):
    """S wr H as permutations of X x Y (index x * |Y| + y): s(x, y) =
    (sbar(x), h_x(y))."""
    nY = len(H_perms[0])
    out = []
    for sb in S_perms:
        for hs in itertools.product(H_perms, repeat=nX):
            out.append(tuple(sb[x] * nY + hs[x][y] for x in range(nX) for y in range(nY)))
    return out


def chapter_5():
    # --- wreath products (p. 47) ---
    S = [tuple(p) for p in itertools.permutations(range(3))]
    Hp = [(0, 1), (1, 0)]                        # Z/2 on Y = Z/2 by left multiplication
    W = wreath_elements(S, Hp, 3)
    Wset = set(W)
    nY = 2
    closed = all(compose(a, b) in Wset for a in W for b in W)

    def is_row_preserving(s):
        rows = [{s[x * nY + y] // nY for y in range(nY)} for x in range(3)]
        return all(len(r) == 1 for r in rows)
    all_rows = [s for s in itertools.permutations(range(6)) if is_row_preserving(s)]
    check(closed and len(Wset) == 6 * 2 ** 3 and len(all_rows) == len(Wset),
          'exc:wreath-subgroup: S wr H is a subgroup of S(X x Y) of order |S| |H|^|X| (S = S_3, H = Z/2)')
    ok = True
    for sb in S:
        s = tuple(sb[x] * nY + y for x in range(3) for y in range(nY))
        sinv = tuple(sorted(range(6), key=lambda z: s[z]))
        for hs in itertools.product(Hp, repeat=3):
            h = tuple(x * nY + hs[x][y] for x in range(3) for y in range(nY))
            lhs = compose(sinv, compose(h, s))
            rhs = tuple(x * nY + hs[sb[x]][y] for x in range(3) for y in range(nY))
            ok = ok and lhs == rhs
    check(ok, 'p. 47: s^-1 (prod h_x) s = prod h_(s(x)) in S wr H')

    # --- the action of S wr H on M^(x)X (p. 48), M = F_3^2, Z/2 swapping ---
    F = GF(3)
    hm = [matrix(F, [[1, 0], [0, 1]]), matrix(F, [[0, 1], [1, 0]])]

    def tensor_action(sb, hs):
        """first prod h_x, then s permuting factors: s(x m_x) = x m_(s^-1 x)."""
        basis = list(itertools.product(range(2), repeat=3))
        ix = {b: i for i, b in enumerate(basis)}
        Mx = matrix(F, 8, 8)
        sinv = [sb.index(x) for x in range(3)]
        for b in basis:
            # prod h_x on e_b: tensor of columns
            vecs = [hm[hs[x]].column(b[x]) for x in range(3)]
            for c in basis:
                coef = vecs[0][c[0]] * vecs[1][c[1]] * vecs[2][c[2]]
                if coef:
                    new = tuple(c[sinv[x]] for x in range(3))
                    Mx[ix[new], ix[b]] += coef
        return Mx
    elems = [(sb, hs) for sb in S for hs in itertools.product(range(2), repeat=3)]
    as_perm = {}
    for sb, hs in elems:
        as_perm[tuple(sb[x] * nY + Hp[hs[x]][y] for x in range(3) for y in range(nY))] = tensor_action(sb, hs)
    ok = all(as_perm[compose(a, b)] == as_perm[a] * as_perm[b] for a in as_perm for b in as_perm)
    check(ok, 'p. 48: H^X acting factorwise and S permuting factors give an action of S wr H on M^(x)X')

    # --- the sign of p. 49 gives an action of S_n on graded tensors ---
    def signed(s, degs):
        n = len(degs)
        eps = sum(degs[x] * degs[y] for x in range(n) for y in range(x + 1, n) if s[x] > s[y])
        sinv = [s.index(x) for x in range(n)]
        return eps % 2, tuple(degs[sinv[x]] for x in range(n))
    ok = True
    for n in range(1, 5):
        perms = list(itertools.permutations(range(n)))
        for degs in itertools.product(range(3), repeat=n):
            for s in perms:
                for t_ in perms:
                    e1, d1 = signed(t_, degs)
                    e2, d2 = signed(s, d1)
                    e3, d3 = signed(compose(s, t_), degs)
                    ok = ok and d2 == d3 and (e1 + e2) % 2 == e3
    check(ok, 'p. 49: s(x u_x) = (-1)^epsilon x u_(s^-1 x) defines an action of S_n (n <= 4, degrees <= 2)')

    # --- the monomial representation (p. 47) ---
    for src, hsrc, name in (('CyclicGroup(IsPermGroup, 4)', 'G -> Subgroup(G, [G.1^2])', '(Z/4, Z/2)'),
                            ('QuaternionGroup(IsPermGroup, 8)', 'G -> Subgroup(G, [G.1])', '(Q_8, Z/4)'),
                            ('SymmetricGroup(3)', 'G -> Subgroup(G, [(1,2,3)])', '(S_3, Z/3)'),
                            ('SymmetricGroup(3)', 'G -> Subgroup(G, [(1,2)])', '(S_3, Z/2)'),
                            ('AlternatingGroup(4)', 'G -> Subgroup(G, [(1,2,3)])', '(A_4, Z/3)')):
        T = gap_group(src, name)
        Hg = gap(hsrc)(T.gap)
        Hl = sorted(int(T.elts.Position(h)) - 1 for h in Hg.AsSSortedList())
        Hpos = {h: i for i, h in enumerate(Hl)}
        reps, seen = [], set()
        for g in range(T.N):
            if g not in seen:
                reps.append(g)
                seen |= {T.m(g, h) for h in Hl}
        nX, nH = len(reps), len(Hl)

        def coset(g):
            return next(i for i, t in enumerate(reps) if T.m(T.inv[t], g) in Hpos)

        def Phi(g, reps=reps):
            # g t = t_g h_(g,t): Phi(g)(t, y) = (t_g, h_(g,t) y), H acting on Y = H
            out = [0] * (nX * nH)
            for i, t in enumerate(reps):
                gt = T.m(g, t)
                j = next(jj for jj, tt in enumerate(reps) if T.m(T.inv[tt], gt) in Hpos)
                h = T.m(T.inv[reps[j]], gt)
                for yi, y in enumerate(Hl):
                    out[i * nH + yi] = j * nH + Hpos[T.m(h, y)]
            return tuple(out)
        Hperms = [tuple(Hpos[T.m(h, y)] for y in Hl) for h in Hl]
        Wg = set(wreath_elements([tuple(p) for p in itertools.permutations(range(nX))], Hperms, nX))
        ims = [Phi(g) for g in range(T.N)]
        hom = all(Phi(T.m(a, b)) == compose(ims[a], ims[b]) for a in range(T.N) for b in range(T.N))
        check(all(x in Wg for x in ims) and hom and len(set(ims)) == T.N,
              'p. 47: the monomial representation Phi : G -> S(G/H) wr H is a monomorphism %s' % name)
        pis = [tuple(coset(T.m(g, t)) for t in reps) for g in range(T.N)]
        core = int(T.gap.Core(Hg).Size())
        check(len(set(pis)) == T.N // core,
              'p. 48: pi : G -> S(G/H) has kernel the core of H (order %d) %s' % (core, name))
        if core > 1:
            refuted(len(set(pis)) == T.N,
                    'p. 48 as printed: "G imbedded in S(G/H)" (pi is not injective) %s' % name)
        # another transversal t h_t: Phi' = u^-1 Phi u with u = prod h_t in H^X
        rng = random.Random(3)
        hts = [Hl[rng.randrange(nH)] for _ in reps]
        reps2 = [T.m(t, h) for t, h in zip(reps, hts)]
        u = tuple(i * nH + Hpos[T.m(hts[i], y)] for i in range(nX) for y in Hl)
        uinv = tuple(sorted(range(nX * nH), key=lambda z: u[z]))
        check(all(Phi(g, reps2) == compose(uinv, compose(ims[g], u)) for g in range(T.N)),
              'p. 47: another transversal conjugates Phi by an element of H^X %s' % name)

    # --- the tensor induced action (p. 46) is an action and factors through Phi ---
    T = gap_group('SymmetricGroup(3)', 'S_3')
    Hl = [T.one, int(T.elts.Position(gap('(1,2)'))) - 1]   # H = Z/2; hm[0] = Id, hm[1] = swap
    Hpos = {h: i for i, h in enumerate(Hl)}
    reps, seen = [], set()
    for g in range(T.N):
        if g not in seen:
            reps.append(g)
            seen |= {T.m(g, h) for h in Hl}

    def pi_h(g):
        out_pi, out_h = [], []
        for t in reps:
            gt = T.m(g, t)
            j = next(jj for jj, tt in enumerate(reps) if T.m(T.inv[tt], gt) in Hpos)
            out_pi.append(j)
            out_h.append(Hpos[T.m(T.inv[reps[j]], gt)])
        return out_pi, out_h

    def tensor_induced(g):
        """g(x_t m_t) = x_t h_(g, pi(g^-1) t) m_(pi(g^-1) t) (p. 46)."""
        pg, hg = pi_h(g)
        pginv = [pg.index(x) for x in range(3)]
        basis = list(itertools.product(range(2), repeat=3))
        ix = {b: i for i, b in enumerate(basis)}
        Mx = matrix(F, 8, 8)
        for b in basis:
            # the factor in position t of the image is h_(g, s) m_s with s = pi(g^-1) t
            vecs = [hm[hg[pginv[t]]].column(b[pginv[t]]) for t in range(3)]
            for c in basis:
                coef = vecs[0][c[0]] * vecs[1][c[1]] * vecs[2][c[2]]
                if coef:
                    Mx[ix[c], ix[b]] += coef
        return Mx
    mats = [tensor_induced(g) for g in range(T.N)]
    check(all(mats[T.m(a, b)] == mats[a] * mats[b] for a in range(6) for b in range(6)),
          'p. 46: the formula for g(x m_t) defines an action of G on M^(x)(G/H) (S_3, H = Z/2, M = F_3^2)')
    check(all(mats[g] == tensor_action(tuple(pi_h(g)[0]), tuple(pi_h(g)[1])) for g in range(6)),
          'p. 48: the action of G on M^(x)(G/H) factors through Phi : G -> S(G/H) wr H')

    # --- the modules M_i (p. 48), M = k + A, A the sign of Z/2, over Q ---
    n = 3
    Wel = [(sb, hs) for sb in S for hs in itertools.product(range(2), repeat=n)]

    def wmul(a, b):
        (s1, h1), (s2, h2) = a, b
        # (s1 h1)(s2 h2) = s1 s2 (s2^-1 h1 s2) h2, (s2^-1 h1 s2)_x = h1_(s2(x))
        return (compose(s1, s2), tuple((h1[s2[x]] + h2[x]) % 2 for x in range(n)))

    unit = (tuple(range(n)), (0,) * n)
    inverse = {a: next(b for b in Wel if wmul(a, b) == unit) for a in Wel}

    def winv(a):
        return inverse[a]

    def chi_M(i, w):
        sb, hs = w
        tot = 0
        for B_ in itertools.combinations(range(n), i):
            if {sb[x] for x in B_} == set(B_):
                tot += (-1) ** sum(hs[x] for x in B_)
        return tot
    for i in range(n + 1):
        B0 = set(range(i))
        L = [w for w in Wel if {w[0][x] for x in B0} == B0]

        def chi_V(w):
            return (-1) ** sum(w[1][x] for x in B0)
        ok = True
        for w in Wel:
            ind = sum(chi_V(wmul(winv(y), wmul(w, y))) for y in Wel if wmul(winv(y), wmul(w, y)) in L)
            ok = ok and ind == len(L) * chi_M(i, w)
        check(ok, 'p. 48 (corrected): M_%d is induced from S\' wr H of A^(x)%d (x) k^(x)%d '
              '(characters on S_3 wr Z/2)' % (i, i, n - i))
    refuted(comb(n, 1) * (n - 1) == chi_M(1, (tuple(range(n)), (0,) * n)),
            'p. 48 as printed: induced from A^(x)1 (x) k^(3-1) (a direct sum of 2 copies) has '
            'dimension 6, but dim M_1 = 3')
    # S' is the stabilizer of the set of the first i points (as corrected); the
    # pointwise stabilizer of {0, 1} is trivial and gives an index 6 != 3
    point = [w for w in Wel if w[0][0] == 0 and w[0][1] == 1]
    check(len(Wel) // len([w for w in Wel if {w[0][0], w[0][1]} == {0, 1}]) == chi_M(2, unit) == 3,
          'p. 48 (corrected): S\' = the set stabilizer of the first 2 points, S\' wr H of index 3 = dim M_2')
    refuted(len(Wel) // len(point) == chi_M(2, unit),
            'p. 48 as printed: S\' "fixes the first i elements" (pointwise: index 6 != dim M_2 = 3)')
    # M_1 as a G-module through Phi is A induced from H (G = S_3, H = Z/2)
    chiM1 = [chi_M(1, (tuple(pi_h(g)[0]), tuple(pi_h(g)[1]))) for g in range(6)]
    sgnH = {Hl[0]: 1, Hl[1]: -1}
    chiInd = [sum(sgnH[T.prod(T.inv[y], g, y)] for y in range(6) if T.prod(T.inv[y], g, y) in sgnH) // 2
              for g in range(6)]
    check(chiM1 == chiInd, 'p. 48: for i = 1 the G-module M_1 (through Phi) is A induced from H '
          '(S_3, H = Z/2, A the sign module)')


def nakaoka_dims(S_src, nX, p, top, signs=True):
    """sum over i + m = n of dim H^i(S, V_m), V_m the degree m part of
    H^*(Z/p, F_p)^(x)X (one basis vector in each degree), S permuting the
    factors with the sign of p. 49."""
    TS = gap_group(S_src, 'S')
    # left action on X: g . x = x^(g^-1) (GAP permutations act on the right)
    acts = [[int(libgap.OnPoints(x + 1, TS.elts[TS.inv[g]])) - 1 for x in range(nX)]
            for g in range(TS.N)]
    out = [0] * (top + 1)
    Res = Resolution(TS, p, top)
    for m in range(top + 1):
        basis = [e for e in itertools.product(range(m + 1), repeat=nX) if sum(e) == m]
        ix = {e: i for i, e in enumerate(basis)}
        rho = []
        for g in range(TS.N):
            s = acts[g]
            A = np.zeros((len(basis), len(basis)), dtype=np.int64)
            for e in basis:
                eps = sum(e[x] * e[y] for x in range(nX) for y in range(x + 1, nX) if s[x] > s[y])
                sinv = [s.index(x) for x in range(nX)]
                new = tuple(e[sinv[x]] for x in range(nX))
                A[ix[new], ix[e]] = (-1) ** eps if signs else 1
            rho.append(A % p)
        dims = Res.dims(top - m, rho)
        for i in range(top - m + 1):
            out[i + m] += dims[i]
    return out


def section_5_3():
    cases = [('C2', [(0, 1), (1, 0)], 2, 6), ('C2', [(0, 1), (1, 0)], 3, 6),
             ('C3', [(0, 1, 2), (1, 2, 0), (2, 0, 1)], 2, 5), ('C3', [(0, 1, 2), (1, 2, 0), (2, 0, 1)], 3, 4),
             ('S3', [tuple(p) for p in itertools.permutations(range(3))], 2, 4)]
    for sname, Sp, p, top in cases:
        nX = len(Sp[0])
        gens = ', '.join('PermList(%s)' % [x + 1 for x in s] for s in Sp)
        S_src = 'Group(%s)' % gens
        W = gap('WreathProduct(CyclicGroup(IsPermGroup, %d), %s)' % (p, S_src))
        TW = gap_group(W, 'Z/%d wr %s' % (p, sname))
        direct = cohomology_dims(TW, p, top)
        nak = nakaoka_dims(S_src, nX, p, top)
        check(direct == nak and int(W.Size()) == len(Sp) * p ** nX,
              'th:nakaoka: dim H^n(%s wr Z/%d, F_%d) = sum dim H^i(%s, H^*(Z/%d)^(x)%d) for n <= %d (%s)'
              % (sname, p, p, sname, p, nX, top, direct))
        if sname == 'C2' and p == 3:
            refuted(direct == nakaoka_dims(S_src, nX, p, top, signs=False),
                    'th:nakaoka without the sign of p. 49 (Z/3 wr Z/2, p = 3)')
    # prop:odd-degree-sum, prime case
    ok = True
    for p in (2, 3, 5, 7):
        cyc = [tuple((x + k) % p for x in range(p)) for k in range(p)]
        for size in range(1, p):
            for B_ in itertools.combinations(range(p), size):
                stab = [s for s in cyc if {s[x] for x in B_} == set(B_)]
                ok = ok and stab == [tuple(range(p))]
    check(ok, 'prop:odd-degree-sum: S cyclic of prime order p on p points meets every S_r x S_s '
          '(0 < r < p) trivially (p <= 7)')


# ===========================================================================
# Chapter 6

class Periodic:
    """The periodic resolution of <h> of order q: basis h^a e_i = (i, a)."""

    def __init__(self, q):
        self.q = q

    def d1(self, i, a):
        q = self.q
        if i == 0:
            return {}
        if i % 2 == 1:
            return {(i - 1, (a + 1) % q): 1, (i - 1, a): -1}
        return {(i - 1, b): 1 for b in range(q)}

    def s1(self, i, a):
        """contracting homotopy of p. 5."""
        q = self.q
        if i % 2 == 0:
            return {(i + 1, b): 1 for b in range(a)}
        return {(i + 1, 0): 1} if a == q - 1 else {}

    def s(self, term):
        """contraction of the tensor power: s(u (x) rest) = s(u) (x) rest +
        e_0 eps(u) (x) s(rest)."""
        out = {}
        if not term:
            return out
        (i, a), rest = term[0], term[1:]
        for k, c in self.s1(i, a).items():
            out[(k,) + rest] = out.get((k,) + rest, 0) + c
        if i == 0 and rest:
            for k, c in self.s(rest).items():
                out[((0, 0),) + k] = out.get(((0, 0),) + k, 0) + c
        return out

    def d(self, term):
        out = {}
        sign = 1
        for pos, (i, a) in enumerate(term):
            for k, c in self.d1(i, a).items():
                kk = term[:pos] + (k,) + term[pos + 1:]
                out[kk] = out.get(kk, 0) + sign * c
            if i % 2 == 1:
                sign = -sign
        return out


def lin_map(f, vec, mod):
    out = {}
    for k, c in vec.items():
        for k2, c2 in f(k).items():
            out[k2] = (out.get(k2, 0) + c * c2) % mod
    return {k: c for k, c in out.items() if c}


def norm_values(p, r):
    """(xhat^(x)p o phi)(e_(a, b)) for a + b = p r, phi : T (x) T -> Q^(x)p an
    E-chain map over the identity of F_p, E = <g1> x <g2>, F = <g2>, cosets
    g1^k: g2 acts diagonally, g1 by moving the factor in position k to
    position k + 1 with the sign of p. 49."""
    Q = Periodic(p)

    def act(u, v, term):
        t = tuple((i, (a + v) % p) for (i, a) in term)
        sign = 1
        for _ in range(u):
            last = t[-1]
            if (last[0] * sum(i for (i, _) in t[:-1])) % 2:
                sign = -sign
            t = (last,) + t[:-1]
        return sign, t

    def dE(a, b):
        out = {}
        if a > 0:
            terms = {1: 1, 0: -1} if a % 2 == 1 else {u: 1 for u in range(p)}
            for u, c in terms.items():
                out[((a - 1, b), (u, 0))] = out.get(((a - 1, b), (u, 0)), 0) + c
        if b > 0:
            terms = {1: 1, 0: -1} if b % 2 == 1 else {v: 1 for v in range(p)}
            for v, c in terms.items():
                k = ((a, b - 1), (0, v))
                out[k] = out.get(k, 0) + (-1) ** a * c
        return out
    phi = {}

    def phi_of_boundary(gen):
        z = {}
        for (g2, (u, v)), c in dE(*gen).items():
            for term, c2 in phi_of(g2).items():
                sg, t = act(u, v, term)
                z[t] = (z.get(t, 0) + c * c2 * sg) % p
        return {k: c for k, c in z.items() if c}

    def phi_of(gen):
        if gen not in phi:
            if sum(gen) == 0:
                phi[gen] = {tuple((0, 0) for _ in range(p)): 1}
            else:
                phi[gen] = lin_map(Q.s, phi_of_boundary(gen), p)
        return phi[gen]
    chain_ok = True
    for n in range(1, p * r + 1):
        for a in range(n + 1):
            chain_ok = chain_ok and lin_map(Q.d, phi_of((a, n - a)), p) == phi_of_boundary((a, n - a))
    # the action is an action commuting with d (spot check on one term)
    t0 = tuple((1, 0) for _ in range(p - 1)) + ((2, 1),)
    s1, t1 = act(1, 0, t0)
    lhs = {k: (c * s1) % p for k, c in Q.d(t1).items()}
    rhs = {}
    for k, c in Q.d(t0).items():
        sg, kk = act(1, 0, k)
        rhs[kk] = (rhs.get(kk, 0) + c * sg) % p
    act_ok = {k: c for k, c in lhs.items() if c} == {k: c for k, c in rhs.items() if c}
    sp_, tp_ = act(p, 0, t0)
    act_ok = act_ok and sp_ == 1 and tp_ == t0
    sgn = (-1) ** (r * (p * (p - 1) // 2))
    vals = {}
    for a in range(p * r + 1):
        v = sum(c for term, c in phi_of((a, p * r - a)).items() if all(i == r for (i, _) in term))
        vals[(a, p * r - a)] = (sgn * v) % p
    return vals, chain_ok and act_ok


def section_6_3():
    for p in (2, 3, 5):
        vals, ok = norm_values(p, 2)
        check(ok, 'prop:norm-elementary: the lift T (x) T -> Q^(x)%d is a chain map of E-modules '
              '(degrees <= %d)' % (p, 2 * p))
        # T (x) T is minimal over F_p: the dual basis e_a^* x e_b^* is a basis of
        # H^(2p)(E, F_p), and x_1^i x_2^j = e_(2i)^* x e_(2j)^* (p. 25-26)
        want = {(a, 2 * p - a): 0 for a in range(2 * p + 1)}
        want[(0, 2 * p)] = 1
        want[(2 * p - 2, 2)] = (-1) % p
        check(vals == want, 'prop:norm-elementary (p. 62): N(x_2) = x_2^%d - x_1^%d x_2 at chain level, '
              'i.e. N(chi) = 1 x chi^p - chi^(p-1) x chi (p = %d)' % (p, p - 1, p))
    for p in prime_range(14):
        R = PolynomialRing(GF(p), 'xi,eta')
        xi, eta = R.gens()
        prod = R.one()
        for i in range(p):
            prod *= eta - i * xi
        check(prod == eta ** p - xi ** (p - 1) * eta,
              'p. 63: prod_(i=0)^(p-1) (eta - i xi) = eta^p - xi^(p-1) eta (p = %d)' % p)
        mons = [xi ** (p - j) * eta ** j for j in range(p + 1)]
        # forms of degree p vanishing on eta = i xi for all i (restriction to F_i)
        A = matrix(GF(p), [[m(1, i) for m in mons] for i in range(p)])
        ker = A.right_kernel()
        check(ker.dimension() == 1 and vector(GF(p), [prod.monomial_coefficient(m) for m in mons]) in ker,
              'p. 63: the forms of degree %d vanishing on the lines F_i are the multiples of '
              'eta^p - xi^(p-1) eta; restricting to F (xi -> 0) gives c = 1' % p)


def section_6_4():
    # Frattini subgroup and N/[G, N] != 1 (p. 65, p. 66)
    for order in (16, 27, 32, 81):
        ok = gap('function(n) local p; p := SmallestRootInt(n); return ForAll(AllSmallGroups(n), '
                 'G -> FrattiniSubgroup(G) = ClosureGroup(DerivedSubgroup(G), Agemo(G, p)) and '
                 'IsElementaryAbelian(G / FrattiniSubgroup(G)) and ForAll(NormalSubgroups(G), '
                 'N -> IsTrivial(N) or CommutatorSubgroup(G, N) <> N)); end')(order)
        check(ok, 'p. 65-66: G_2 = [G, G] G^p, G/G_2 elementary abelian, N/[G, N] != 1 for '
              'normal N != 1 (all groups of order %d)' % order)
    # p. 67 (corrected): the non-elementary abelian groups of order 8
    ids = gap('List(Filtered(AllSmallGroups(8), G -> not IsElementaryAbelian(G)), IdGroup)')
    ids = sorted(tuple(int(a) for a in x) for x in ids)
    known = gap('List([CyclicGroup(8), DirectProduct(CyclicGroup(2), CyclicGroup(4)), '
                'DihedralGroup(8), QuaternionGroup(8)], IdGroup)')
    known = sorted(tuple(int(a) for a in x) for x in known)
    check(ids == known == [(8, 1), (8, 2), (8, 3), (8, 4)],
          'p. 67 (corrected): the non-elementary abelian groups of order 8 are Z/8, Z/2 x Z/4, D_8, Q_8')
    refuted(len(ids) == 3, 'p. 67 as printed: only Z/2 x Z/4, D_8 and Q_8 (Z/8 is missing)')
    ok = gap('ForAll(Filtered(AllSmallGroups(8), G -> not IsElementaryAbelian(G)), G -> '
             'ForAny(NormalSubgroups(G), N -> Size(N) = 4 and IsCyclic(N)))')
    check(ok, 'p. 67: each of them has a cyclic normal subgroup of order 4')
    for p in (3, 5):
        ok = gap('function(p) return Number(Filtered(AllSmallGroups(p^3), G -> not '
                 'IsElementaryAbelian(G)), G -> Exponent(G) = p) = 1; end')(p)
        check(ok, 'p. 67: exactly one non-elementary abelian group of order %d^3 has exponent %d' % (p, p))
    # the last step of the proof of th:serre for p^(1+2)_+ (pp. 66-67)
    for p in (3, 5):
        K = gap_group('ExtraspecialGroup(%d^3, %d)' % (p, p), 'p^(1+2)_+')
        Z = [z for z in range(K.N) if all(K.m(z, g) == K.m(g, z) for g in range(K.N))]
        z = next(x for x in Z if x != K.one)
        y = next(g for g in range(K.N) if g not in Z)
        # H = <y, z> elementary abelian of rank 2, maximal; x outside H
        Hset = {K.prod(*([y] * i + [z] * j)) for i in range(p) for j in range(p)}
        x = next(g for g in range(K.N) if g not in Hset)
        ok = len(Hset) == p * p and all(K.m(a, b) == K.m(b, a) for a in Hset for b in Hset)
        ok = ok and all(K.prod(*([a] * p)) == K.one for a in range(K.N))
        # x^-1 y x = y z^c with c != 0, and the fixed points of x on Hom(H, F_p)
        yx = K.prod(K.inv[x], y, x)
        c = next(cc for cc in range(p) if K.prod(*([y] + [z] * cc)) == yx)

        def ev(eta, h):          # eta = (eta(y), eta(z)) on h = y^i z^j
            i, j = next((i, j) for i in range(p) for j in range(p) if K.prod(*([y] * i + [z] * j)) == h)
            return (eta[0] * i + eta[1] * j) % p
        fixed = [eta for eta in itertools.product(range(p), repeat=2)
                 if all(ev(eta, K.prod(K.inv[x], h, x)) == ev(eta, h) for h in Hset)]
        ok = ok and c != 0 and len(fixed) == p and all(eta[1] == 0 for eta in fixed)
        check(ok, 'th:serre, proof (p. 67): in p^(1+2)_+ (p = %d), x acts on Hom(H, Z/p) by a '
              'non-trivial unipotent map whose fixed eta vanish on G_2' % p)
    # cor:serre for p = 2 on bar cochains (products of degree 1 classes)
    for order in (4, 8, 16):
        for i in range(1, int(gap('NrSmallGroups(%d)' % order)) + 1):
            T = gap_group('SmallGroup(%d, %d)' % (order, i))
            elem = bool(T.gap.IsElementaryAbelian())
            B = BarCochains(T, GF(2), 3)
            alphas = _homs_to_f2(T)        # the non-zero elements of H^1 = Hom(G, F_2)
            rank = int(gap('function(G) return Length(Filtered(AbelianInvariants(G), IsEvenInt)); end')(T.gap))
            check(len(alphas) == 2 ** rank - 1,
                  'the %d non-zero elements of Hom(SmallGroup(%d, %d), F_2) are found' % (2 ** rank - 1, order, i))
            found = None
            for length in (1, 2, 3):
                for combo in itertools.combinations_with_replacement(range(len(alphas)), length):
                    v = alphas[combo[0]]
                    for k, j in enumerate(combo[1:], start=1):
                        v = B.cup(k, v, 1, alphas[j])
                    if B.is_coboundary(length, v):
                        found = length
                        break
                if found:
                    break
            if elem:
                check(found is None, 'cor:serre, p = 2: no product of <= 3 non-zero classes of H^1 '
                      'vanishes for the elementary abelian SmallGroup(%d, %d)' % (order, i))
            else:
                check(found is not None, 'cor:serre, p = 2: SmallGroup(%d, %d) has a vanishing product of '
                      '%s non-zero classes of H^1' % (order, i, found))
    # p = 3: delta(alpha) = 0 for Z/9; no product of two non-zero Bocksteins vanishes for (Z/3)^2
    T = abelian_group([9])
    B = BarCochains(T, GF(3), 2)
    lift = vector(ZZ, [t[0] % 3 for t in B.tup[1]])
    Bz = BarCochains(T, ZZ, 2)
    dl = Bz.d(1) * lift
    beta = vector(GF(3), [c // 3 for c in dl])
    check(all(c % 3 == 0 for c in dl) and B.is_coboundary(2, beta),
          'cor:serre, p = 3: for Z/9 the Bockstein of alpha (a -> a mod 3) is 0 (p. 66: beta^2 = 0)')
    T = abelian_group([3, 3])
    B = BarCochains(T, GF(3), 4)
    Bz = BarCochains(T, ZZ, 2)
    bocks = []
    for a1, a2 in itertools.product(range(3), repeat=2):
        if (a1, a2) == (0, 0):
            continue
        lift = vector(ZZ, [(a1 * T.elts_tuples[t[0]][0] + a2 * T.elts_tuples[t[0]][1]) % 3 for t in Bz.tup[1]])
        dl = Bz.d(1) * lift
        bocks.append(vector(GF(3), [c // 3 for c in dl]))
    ok = all(not B.is_coboundary(4, B.cup(2, u, 2, v)) for u in bocks for v in bocks)
    check(ok, 'cor:serre, p = 3: no product of two non-zero Bocksteins vanishes for (Z/3)^2')


def _homs_to_f2(T):
    """all non-zero homomorphisms G -> F_2 as normalized 1-cochains."""
    nonid = [g for g in range(T.N) if g != T.one]
    out = []
    gens = T.gens
    for vals in itertools.product(range(2), repeat=len(gens)):
        if not any(vals):
            continue
        f = {T.one: 0}
        frontier = [T.one]
        okh = True
        while frontier and okh:
            x = frontier.pop()
            for g, v in zip(gens, vals):
                y = T.m(x, g)
                val = (f[x] + v) % 2
                if y in f:
                    okh = okh and f[y] == val
                else:
                    f[y] = val
                    frontier.append(y)
        if okh and all((f[T.m(a, b)] - f[a] - f[b]) % 2 == 0 for a in range(T.N) for b in range(T.N)):
            v = vector(GF(2), [f[g] for g in nonid])
            if v not in out:
                out.append(v)
    return out


SECTIONS = [chapter_1, section_2_1, section_2_3, section_2_4, section_2_5, section_3_2,
            section_3_3, section_3_4, section_3_5, chapter_4, chapter_5, section_5_3,
            section_6_3, section_6_4]


def main(only=()):
    """Run every section (or, for development, only the named ones)."""
    for sec in SECTIONS:
        if not only or sec.__name__ in only:
            sec()
    print('ok %s: %d checks' % (SCOPE, COUNT[0]))


if __name__ == '__main__':
    main(tuple(sys.argv[1:]))
