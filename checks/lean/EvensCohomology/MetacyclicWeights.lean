import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic.Module

/-!
# The weight argument of the Example of Section 7.3 (as corrected)

Section 7.3, the Example after Proposition 7.3.2, pp. 85–86 (passage
`passage:metacyclic-weight-argument`; corrections C054, C055).  For `p` odd and
`G = ⟨a, b | a^(p²) = b^p = 1, b a b⁻¹ = a^(1+p)⟩`, the corrected text takes the
automorphism `φ(a) = a^r`, `φ(b) = b` with `r` a primitive root modulo `p`, and
states that on cohomology with coefficients in a field `k` of characteristic `p`
`φ^*(β_i) = β_i`, `φ^*(ζ̃_(2j-1)) = r^j ζ̃_(2j-1)` (`j = 1, …, p`) and
`φ^*(ζ̃_(2p)) = r ζ̃_(2p)`, where `ζ̃_(2j-1) = ζ̃_(2p) ζ̃_(2j-2p-1)` for `j > p`.
By positions in `E_∞`,
`ζ̃_(2i-1) ζ̃_(2j-1) = c β_1 ζ̃_(2(i+j-1)-1)` for `i + j ≤ p + 1`, and
`= c β_1 ζ̃_(2(i+j-1)-1) + d β_2^(i+j-p-1) ζ̃_(2p) + e β_1 β_2^(i+j-p-1) ζ̃_(2p-1)`
for `p + 1 < i + j ≤ 2p - 1`; "with the exception of the case `i + j = 2p - 1`
… the only values of the constants consistent with the action of `φ^*` are 0",
and in that case "the same argument shows that `c = 0`".

Notation.  `p` is a prime (`Fact p.Prime`) with `p ≠ 2`; `r : ZMod p` with
`orderOf r = p - 1` is the primitive root; `k` is a field with an algebra
structure over `ZMod p` (so of characteristic `p`), and a weight `r^n` acts on
`k`-vectors through `algebraMap (ZMod p) k`.  `A` is a `k`-algebra standing for
`H^*(G, k)` (not assumed commutative) and `φ : A →ₐ[k] A` for `φ^*`; `β₁ β₂`
are `β_1, β_2` and `ζ m` is `ζ̃_m`.  `s = i + j`.

Weights in `ZMod p` (what the corrected text needs):
* `pow_eq_pow_iff`: `r^m = r^n ↔ m ≡ n mod (p - 1)`; `pow_prime_self`: `r^p = r`.
* `pow_ne_pow_pred`: `r^s ≠ r^(s-1)` (the `c`-term, `i + j ≤ p + 1`, where
  `ζ̃_(2(i+j-1)-1)` has weight `r^(i+j-1)`).
* `pow_ne_pow_sub_prime`: `r^s ≠ r^(s-p)` (the `c`-term for `i + j - 1 > p`,
  where `ζ̃_(2(i+j-1)-1) = ζ̃_(2p) ζ̃_(2(i+j-1-p)-1)` has weight `r^(i+j-p)`).
* `pow_eq_self_iff`, `pow_eq_pow_prime_iff`: for `p + 1 < s ≤ 2p - 1`,
  `r^s = r ↔ s = 2p - 1` and `r^s = r^p ↔ s = 2p - 1` (the `d`- and `e`-terms,
  of weights `r` and `r^p`): the weights separate except for `s = 2p - 1`,
  where they coincide.
* `printed_weights_coincide`: with the printed `φ(a) = a^2` and `p = 7`,
  `i + j = 10` (in the range, `≠ 13`), `2^10 = 2 = 2^7` in `F_7`: the weights
  of the left side and of the `d`- and `e`-terms coincide, so the printed
  argument cannot exclude `d, e` there.

The consequence for the constants:
* `weight_mul`: weights multiply under the algebra map `φ`.
* `eliminate`: if `x = c u + d v + e t` with `u, v, t` linearly independent and
  `φ` multiplying `x, u, v, t` by `λ, μ_u, μ_v, μ_t`, then
  `c (μ_u - λ) = d (μ_v - λ) = e (μ_t - λ) = 0`.
* `const_low`: for `1 ≤ i, j`, `i + j ≤ p + 1`, `c = 0` (if
  `β_1 ζ̃_(2(i+j-1)-1) ≠ 0`).
* `const_high`: for `1 ≤ i, j ≤ p`, `p + 1 < i + j ≤ 2p - 1`, `c = 0`, and
  `d = e = 0` unless `i + j = 2p - 1`.

Hypotheses and their sources: the values of `φ^*` on `β_i`, `ζ̃_(2j-1)`,
`ζ̃_(2p)` and the definition of `ζ̃_(2j-1)` for `j > p` are the text's
(pp. 85–86; "it is possible to check", Exercise 7.3.2(a)); the shape of the
relations comes from the positions in `E_∞`; the linear independence of the
three classes multiplying `c, d, e` (and `β_1 ζ̃_(2(i+j-1)-1) ≠ 0`) is assumed:
they lie in different filtration degrees with non-zero images in `E_∞`.

Not covered: that `φ` is an automorphism of `G` (`b a^r b⁻¹ = (a^r)^(1+p)`), the
values of `φ^*` (checked for `p = 3, 5, 7` in `checks/sage/ch7-10.py`), the
spectral sequence and the shape of the relations, the independence of the
classes, and the exceptional case `i + j = 2p - 1` (`d = 0` by multiplying with
`ζ̃_(2p-1)`, `e = 0` by multiplying with `β_2`).  The weight arithmetic is also
checked for every prime `3 ≤ p < 200` in `checks/sage/ch7-10.py`.
-/

namespace EvensCohomology.MetacyclicWeights

variable {p : ℕ} [hp : Fact p.Prime]

section weights

variable {r : ZMod p}

/-- Powers of an element of order `p - 1` agree exactly when the exponents
agree modulo `p - 1`. -/
theorem pow_eq_pow_iff (hr : orderOf r = p - 1) {m n : ℕ} :
    r ^ m = r ^ n ↔ m ≡ n [MOD p - 1] := by
  have h2 := hp.out.two_le
  have hfin : IsOfFinOrder r := orderOf_pos_iff.mp (by omega)
  rw [hfin.pow_eq_pow_iff_modEq, hr]

/-- `r^p = r`. -/
theorem pow_prime_self (hr : orderOf r = p - 1) : r ^ p = r := by
  have h1 := hp.out.one_le
  have h := pow_orderOf_eq_one r
  rw [hr] at h
  calc r ^ p = r ^ (p - 1) * r := by rw [← pow_succ, Nat.sub_add_cancel h1]
    _ = r := by rw [h, one_mul]

/-- The weight of the `c`-term for `i + j ≤ p + 1`: `r^s ≠ r^(s-1)`. -/
theorem pow_ne_pow_pred (hp2 : p ≠ 2) (hr : orderOf r = p - 1) {s : ℕ} (hs : 1 ≤ s) :
    r ^ s ≠ r ^ (s - 1) := by
  intro h
  have h2 := hp.out.two_le
  rw [pow_eq_pow_iff hr] at h
  have hd : p - 1 ∣ s - (s - 1) := (Nat.modEq_iff_dvd' (Nat.sub_le s 1)).mp h.symm
  have e : s - (s - 1) = 1 := by omega
  rw [e] at hd
  have := Nat.le_of_dvd one_pos hd
  omega

/-- The weight of the `c`-term for `i + j - 1 > p`: `r^s ≠ r^(s-p)`. -/
theorem pow_ne_pow_sub_prime (hp2 : p ≠ 2) (hr : orderOf r = p - 1) {s : ℕ}
    (hs : p ≤ s) : r ^ s ≠ r ^ (s - p) := by
  intro h
  have h2 := hp.out.two_le
  rw [pow_eq_pow_iff hr] at h
  have hd : p - 1 ∣ s - (s - p) := (Nat.modEq_iff_dvd' (Nat.sub_le s p)).mp h.symm
  have e : s - (s - p) = p := by omega
  rw [e] at hd
  have hd1 : p - 1 ∣ p - (p - 1) := Nat.dvd_sub hd (dvd_refl _)
  have e1 : p - (p - 1) = 1 := by omega
  rw [e1] at hd1
  have := Nat.le_of_dvd one_pos hd1
  omega

/-- The weight of the `e`-term: for `p + 1 < s ≤ 2p - 1`, `r^s = r^p` only for
`s = 2p - 1`. -/
theorem pow_eq_pow_prime_iff (hr : orderOf r = p - 1) {s : ℕ} (h1 : p + 1 < s)
    (h2 : s ≤ 2 * p - 1) : r ^ s = r ^ p ↔ s = 2 * p - 1 := by
  rw [pow_eq_pow_iff hr]
  constructor
  · intro h
    have hd : p - 1 ∣ s - p := (Nat.modEq_iff_dvd' (by omega)).mp h.symm
    have := Nat.le_of_dvd (by omega) hd
    omega
  · intro h
    refine ((Nat.modEq_iff_dvd' (by omega)).mpr ⟨1, by omega⟩).symm

/-- The weight of the `d`-term: for `p + 1 < s ≤ 2p - 1`, `r^s = r` only for
`s = 2p - 1`. -/
theorem pow_eq_self_iff (hr : orderOf r = p - 1) {s : ℕ} (h1 : p + 1 < s)
    (h2 : s ≤ 2 * p - 1) : r ^ s = r ↔ s = 2 * p - 1 := by
  have h := pow_eq_pow_prime_iff hr h1 h2
  rwa [pow_prime_self hr] at h

/-- The printed `φ(a) = a^2` fails for `p = 7`: for `i + j = 10` the left side,
the `d`-term and the `e`-term all have weight `2`. -/
theorem printed_weights_coincide : (2 : ZMod 7) ^ 10 = 2 ∧ (2 : ZMod 7) ^ 10 = 2 ^ 7 := by
  decide

end weights

section constants

variable {k A : Type*} [Field k] [Algebra (ZMod p) k] [Ring A] [Algebra k A]

/-- Weights multiply under an algebra map. -/
theorem weight_mul (φ : A →ₐ[k] A) {x y : A} {a b : ZMod p}
    (hx : φ x = algebraMap (ZMod p) k a • x) (hy : φ y = algebraMap (ZMod p) k b • y) :
    φ (x * y) = algebraMap (ZMod p) k (a * b) • (x * y) := by
  rw [map_mul, hx, hy, smul_mul_smul_comm, map_mul]

/-- Comparing weights in a relation `x = c u + d v + e t` with `u, v, t`
linearly independent. -/
theorem eliminate (φ : A →ₐ[k] A) {x u v t : A} {lam μu μv μt c d e : k}
    (hx : φ x = lam • x) (hu : φ u = μu • u) (hv : φ v = μv • v) (ht : φ t = μt • t)
    (hrel : x = c • u + d • v + e • t)
    (hind : ∀ a b c : k, a • u + b • v + c • t = 0 → a = 0 ∧ b = 0 ∧ c = 0) :
    c * (μu - lam) = 0 ∧ d * (μv - lam) = 0 ∧ e * (μt - lam) = 0 := by
  subst hrel
  apply hind
  have h1 : φ (c • u + d • v + e • t) = c • μu • u + d • μv • v + e • μt • t := by
    rw [map_add, map_add, map_smul, map_smul, map_smul, hu, hv, ht]
  calc (c * (μu - lam)) • u + (d * (μv - lam)) • v + (e * (μt - lam)) • t
      = (c • μu • u + d • μv • v + e • μt • t) - lam • (c • u + d • v + e • t) := by
        module
    _ = 0 := by rw [← h1, ← hx, sub_self]

variable (φ : A →ₐ[k] A) (r : ZMod p) (β₁ β₂ : A) (ζ : ℕ → A)
  (hβ₁ : φ β₁ = β₁) (hβ₂ : φ β₂ = β₂)
  (hodd : ∀ j, 1 ≤ j → j ≤ p →
    φ (ζ (2 * j - 1)) = algebraMap (ZMod p) k (r ^ j) • ζ (2 * j - 1))
  (h2p : φ (ζ (2 * p)) = algebraMap (ZMod p) k r • ζ (2 * p))
  (hprod : ∀ j, p < j → ζ (2 * j - 1) = ζ (2 * p) * ζ (2 * j - 2 * p - 1))

omit [Ring A] [Algebra k A] in
theorem algebraMap_sub_ne {a b : ZMod p} (h : a ≠ b) :
    algebraMap (ZMod p) k a - algebraMap (ZMod p) k b ≠ 0 := by
  rw [← map_sub]
  exact ((sub_ne_zero.mpr h).isUnit.map (algebraMap (ZMod p) k)).ne_zero

include hβ₁ hodd in
/-- `i + j ≤ p + 1`: `ζ̃_(2i-1) ζ̃_(2j-1) = c β_1 ζ̃_(2(i+j-1)-1)` forces `c = 0`. -/
theorem const_low (hp2 : p ≠ 2) (hr : orderOf r = p - 1) {i j : ℕ} (hi : 1 ≤ i)
    (hj : 1 ≤ j) (hij : i + j ≤ p + 1) {c : k}
    (hrel : ζ (2 * i - 1) * ζ (2 * j - 1) = c • (β₁ * ζ (2 * (i + j - 1) - 1)))
    (hne : β₁ * ζ (2 * (i + j - 1) - 1) ≠ 0) : c = 0 := by
  have hx := weight_mul φ (hodd i hi (by omega)) (hodd j hj (by omega))
  rw [← pow_add] at hx
  have hu : φ (β₁ * ζ (2 * (i + j - 1) - 1))
      = algebraMap (ZMod p) k (r ^ (i + j - 1)) • (β₁ * ζ (2 * (i + j - 1) - 1)) := by
    rw [map_mul, hβ₁, hodd (i + j - 1) (by omega) (by omega), mul_smul_comm]
  have e1 : φ (c • (β₁ * ζ (2 * (i + j - 1) - 1)))
      = c • algebraMap (ZMod p) k (r ^ (i + j - 1)) • (β₁ * ζ (2 * (i + j - 1) - 1)) := by
    rw [map_smul, hu]
  have e2 : φ (c • (β₁ * ζ (2 * (i + j - 1) - 1)))
      = algebraMap (ZMod p) k (r ^ (i + j)) • (c • (β₁ * ζ (2 * (i + j - 1) - 1))) := by
    rw [← hrel, hx]
  have h : (c * (algebraMap (ZMod p) k (r ^ (i + j - 1)) - algebraMap (ZMod p) k (r ^ (i + j))))
      • (β₁ * ζ (2 * (i + j - 1) - 1)) = 0 := by
    calc _ = c • algebraMap (ZMod p) k (r ^ (i + j - 1)) • (β₁ * ζ (2 * (i + j - 1) - 1))
          - algebraMap (ZMod p) k (r ^ (i + j)) • (c • (β₁ * ζ (2 * (i + j - 1) - 1))) := by
          module
      _ = 0 := by rw [← e1, ← e2, sub_self]
  exact (mul_eq_zero.mp ((smul_eq_zero.mp h).resolve_right hne)).resolve_right
    (algebraMap_sub_ne (pow_ne_pow_pred hp2 hr (by omega : 1 ≤ i + j)).symm)

include hβ₁ hβ₂ hodd h2p hprod in
/-- `p + 1 < i + j ≤ 2p - 1`: `c = 0`, and `d = e = 0` unless `i + j = 2p - 1`. -/
theorem const_high (hp2 : p ≠ 2) (hr : orderOf r = p - 1) {i j : ℕ} (hi : 1 ≤ i)
    (hi' : i ≤ p) (hj : 1 ≤ j) (hj' : j ≤ p) (hlo : p + 1 < i + j)
    (hhi : i + j ≤ 2 * p - 1) {c d e : k}
    (hrel : ζ (2 * i - 1) * ζ (2 * j - 1)
      = c • (β₁ * ζ (2 * (i + j - 1) - 1)) + d • (β₂ ^ (i + j - p - 1) * ζ (2 * p))
        + e • (β₁ * β₂ ^ (i + j - p - 1) * ζ (2 * p - 1)))
    (hind : ∀ a b c : k, a • (β₁ * ζ (2 * (i + j - 1) - 1))
      + b • (β₂ ^ (i + j - p - 1) * ζ (2 * p))
      + c • (β₁ * β₂ ^ (i + j - p - 1) * ζ (2 * p - 1)) = 0 → a = 0 ∧ b = 0 ∧ c = 0) :
    c = 0 ∧ (i + j ≠ 2 * p - 1 → d = 0 ∧ e = 0) := by
  have hx := weight_mul φ (hodd i hi hi') (hodd j hj hj')
  rw [← pow_add] at hx
  -- `ζ̃_(2(i+j-1)-1) = ζ̃_(2p) ζ̃_(2(i+j-1-p)-1)` has weight `r^(i+j-p)`.
  have hm : 2 * (i + j - 1) - 2 * p - 1 = 2 * (i + j - 1 - p) - 1 := by omega
  have hu : φ (β₁ * ζ (2 * (i + j - 1) - 1))
      = algebraMap (ZMod p) k (r ^ (i + j - p)) • (β₁ * ζ (2 * (i + j - 1) - 1)) := by
    have hz := weight_mul φ h2p (hodd (i + j - 1 - p) (by omega) (by omega))
    rw [← hm, ← hprod (i + j - 1) (by omega), ← pow_succ',
      show i + j - 1 - p + 1 = i + j - p by omega] at hz
    rw [map_mul, hβ₁, hz, mul_smul_comm]
  have hv : φ (β₂ ^ (i + j - p - 1) * ζ (2 * p))
      = algebraMap (ZMod p) k r • (β₂ ^ (i + j - p - 1) * ζ (2 * p)) := by
    rw [map_mul, map_pow, hβ₂, h2p, mul_smul_comm]
  have ht : φ (β₁ * β₂ ^ (i + j - p - 1) * ζ (2 * p - 1))
      = algebraMap (ZMod p) k (r ^ p) • (β₁ * β₂ ^ (i + j - p - 1) * ζ (2 * p - 1)) := by
    rw [map_mul, map_mul, map_pow, hβ₁, hβ₂, hodd p hp.out.one_le le_rfl, mul_smul_comm]
  obtain ⟨hc, hd, he⟩ := eliminate φ hx hu hv ht hrel hind
  refine ⟨(mul_eq_zero.mp hc).resolve_right ?_, fun hs => ⟨?_, ?_⟩⟩
  · exact algebraMap_sub_ne (pow_ne_pow_sub_prime hp2 hr (by omega)).symm
  · refine (mul_eq_zero.mp hd).resolve_right (algebraMap_sub_ne ?_)
    rw [ne_comm, Ne, pow_eq_self_iff hr hlo hhi]
    exact hs
  · refine (mul_eq_zero.mp he).resolve_right (algebraMap_sub_ne ?_)
    rw [ne_comm, Ne, pow_eq_pow_prime_iff hr hlo hhi]
    exact hs

end constants

end EvensCohomology.MetacyclicWeights

#print axioms EvensCohomology.MetacyclicWeights.pow_eq_pow_iff
#print axioms EvensCohomology.MetacyclicWeights.pow_prime_self
#print axioms EvensCohomology.MetacyclicWeights.pow_ne_pow_pred
#print axioms EvensCohomology.MetacyclicWeights.pow_ne_pow_sub_prime
#print axioms EvensCohomology.MetacyclicWeights.pow_eq_pow_prime_iff
#print axioms EvensCohomology.MetacyclicWeights.pow_eq_self_iff
#print axioms EvensCohomology.MetacyclicWeights.printed_weights_coincide
#print axioms EvensCohomology.MetacyclicWeights.weight_mul
#print axioms EvensCohomology.MetacyclicWeights.eliminate
#print axioms EvensCohomology.MetacyclicWeights.algebraMap_sub_ne
#print axioms EvensCohomology.MetacyclicWeights.const_low
#print axioms EvensCohomology.MetacyclicWeights.const_high
