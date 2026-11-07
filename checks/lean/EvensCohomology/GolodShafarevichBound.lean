import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The numerical core of the Golod–Shafarevich inequality

Section 2.4, proof of Theorem 2.4.1 (`th:golod-shafarevich`), pp. 14–16 (as
corrected: `G` non-trivial, C016).  From the dimension equality
`e_j + d_(j+1) = d d_j` (`eq:dimension-equality`) and the inequalities
`r (d_0 + ⋯ + d_(j-1)) ≥ e_0 + ⋯ + e_j`, `j ≥ 1` (`eq:poincare-inequality`),
the book forms the Poincaré series `d(t)`, `e(t)`, obtains
`(r t² - d t + 1) d(t) ≥ 1` for `0 < t < 1`, evaluates at `t = d / 2r` (which
lies in the interval because `r ≥ d`) and concludes `d² - 4r < 0`.

Notation.  `d r : ℕ` are the book's `d = dim H^1(G, F_p)`, `r = dim H^2(G, F_p)`;
`a j` is the book's `d_j = dim I^j / I^(j+1)` (renamed to avoid the clash with
`d`), `e j` is `e_j = dim Q_j / Q_(j+1)`; `q` is `dim kG`.

Hypotheses and where they come from:
* `ha0 : a 0 = 1` — `I^0 = kG`, so `d_0 = 1`;
* `he0 : e 0 = 0` — `Q_1 = Q` since `Im g = Ker f ⊆ I P`;
* `hrec` — the display `eq:dimension-equality`;
* `hineq` — the display `eq:poincare-inequality`;
* `hfin : ∃ N, ∀ j ≥ N, a j = 0` — `I` is nilpotent, so the series are
  polynomials;
* `hd : 1 ≤ d` — `G ≠ 1` (the correction C016);
* `hdr : d ≤ r` — proved from the dimension count of `Q → P → I → 0` as
  `le_of_dim_count`: `d q ≤ r q + (q - 1)` with `q ≥ 1` gives `d ≤ r`.

Declarations:
* `le_of_dim_count`: `d q ≤ r q + (q - 1)`, `1 ≤ q` ⟹ `d ≤ r`.
* `golod_shafarevich`: `d² < 4r` from the hypotheses above.  The proof stays
  with finite sums over `ℚ` at `t = d / 2r`: the recursion gives
  `t E = d t A - A + 1` for `A = Σ a_j t^j`, `E = Σ e_j t^j`; Abel summation of
  the partial-sum inequalities gives `E ≤ r t A` (this is the book's comparison
  of `e(t) / (1 - t)` with `r t d(t) / (1 - t)`); so `(r t² - d t + 1) A ≥ 1`
  with `A ≥ 1`, while `r t² - d t + 1 = 1 - d² / 4r`.

Not covered: the module theory that yields the hypotheses — the minimal
resolution, the ranks `d, r` of `P_1, P_2` and their identification with
`dim H^1`, `dim H^2`, the filtrations `I^j P`, `Q_j`, the exactness of
`0 → Q_j / Q_(j+1) → I^j P / I^(j+1) P → I^(j+1) / I^(j+2) → 0`, and the
inequality `dim Q / I^j Q ≥ dim Q / Q_(j+1)`.  The inequality and every step of
the proof are checked on all groups of order `2^(≤5)`, `3^(≤4)`, `5^(≤3)`,
`7^(≤2)` in `checks/sage/ch1-6.py`.
-/

namespace EvensCohomology.GolodShafarevichBound

open Finset

/-- p. 16: from `r q + q - 1 ≥ d q` and `q ≥ 1`, `r ≥ d` ("since both are
integers"). -/
theorem le_of_dim_count {d r q : ℕ} (hq : 1 ≤ q) (h : d * q ≤ r * q + (q - 1)) :
    d ≤ r := by
  by_contra hlt
  have h1 : (r + 1) * q ≤ d * q := Nat.mul_le_mul_right q (by omega)
  have e : (r + 1) * q = r * q + q := by ring
  omega

/-- Theorem 2.4.1, the numerical part: the hypotheses of the proof give
`d² < 4r`. -/
theorem golod_shafarevich {d r : ℕ} (hd : 1 ≤ d) (hdr : d ≤ r) (a e : ℕ → ℕ)
    (hfin : ∃ N, ∀ j, N ≤ j → a j = 0) (ha0 : a 0 = 1) (he0 : e 0 = 0)
    (hrec : ∀ j, e j + a (j + 1) = d * a j)
    (hineq : ∀ j, 1 ≤ j → ∑ i ∈ range (j + 1), e i ≤ r * ∑ i ∈ range j, a i) :
    d ^ 2 < 4 * r := by
  obtain ⟨N, hN⟩ := hfin
  have hN1 : 1 ≤ N := by
    by_contra h0
    have := hN 0 (by omega)
    omega
  have hr0 : (0 : ℚ) < r := by exact_mod_cast (by omega : 0 < r)
  set t : ℚ := (d : ℚ) / (2 * r) with ht
  have ht0 : 0 ≤ t := by positivity
  have ht1 : t ≤ 1 := by
    rw [ht, div_le_one (by positivity)]
    have : (d : ℚ) ≤ r := by exact_mod_cast hdr
    linarith
  -- The recursion over `ℚ`, and `e j = 0` beyond `N`.
  have he : ∀ j, (e j : ℚ) = d * a j - a (j + 1) := by
    intro j
    have := hrec j
    have hq : ((e j + a (j + 1) : ℕ) : ℚ) = ((d * a j : ℕ) : ℚ) := by rw [this]
    push_cast at hq
    linarith
  have heN : e N = 0 := by
    have := hrec N
    rw [hN N le_rfl, hN (N + 1) (by omega)] at this
    omega
  set A : ℚ := ∑ j ∈ range N, (a j : ℚ) * t ^ j with hA
  set E : ℚ := ∑ j ∈ range N, (e j : ℚ) * t ^ j with hE
  -- Step 1: `t E = d t A - (A - 1)`.
  have hshift : ∑ j ∈ range N, (a (j + 1) : ℚ) * t ^ (j + 1) = A - 1 := by
    have h := sum_range_succ' (fun j => (a j : ℚ) * t ^ j) N
    rw [sum_range_succ, hN N le_rfl, ha0] at h
    simp only [Nat.cast_zero, zero_mul, add_zero, Nat.cast_one, pow_zero, one_mul] at h
    rw [hA]
    linarith
  have hstep1 : t * E = d * t * A - (A - 1) := by
    have h : t * E = ∑ j ∈ range N, ((d : ℚ) * t * ((a j : ℚ) * t ^ j)
        - (a (j + 1) : ℚ) * t ^ (j + 1)) := by
      rw [hE, mul_sum]
      refine sum_congr rfl fun j _ => ?_
      rw [he j]
      ring
    rw [h, sum_sub_distrib, ← mul_sum, hshift]
  -- Step 2 (Abel summation): `E ≤ r t A`.
  set c : ℕ → ℚ := fun j => (r : ℚ) * ∑ i ∈ range j, (a i : ℚ)
    - ∑ i ∈ range (j + 1), (e i : ℚ) with hc
  have hc0 : ∀ j, 0 ≤ c j := by
    intro j
    rcases Nat.eq_zero_or_pos j with rfl | hj
    · simp [hc, he0]
    · have h := hineq j hj
      have hq : ((∑ i ∈ range (j + 1), e i : ℕ) : ℚ) ≤ ((r * ∑ i ∈ range j, a i : ℕ) : ℚ) := by
        exact_mod_cast h
      push_cast at hq
      simp only [hc]
      linarith
  have habel : ∀ K, (r : ℚ) * t * ∑ j ∈ range K, (a j : ℚ) * t ^ j
      - ∑ j ∈ range (K + 1), (e j : ℚ) * t ^ j
      = (1 - t) * ∑ j ∈ range (K + 1), c j * t ^ j + c K * t ^ (K + 1) := by
    intro K
    induction K with
    | zero => simp [hc]; ring
    | succ K ih =>
      have hcK : c (K + 1) = c K + r * a K - e (K + 1) := by
        simp only [hc, sum_range_succ]
        ring
      rw [sum_range_succ (fun j => (a j : ℚ) * t ^ j) K,
        sum_range_succ (fun j => (e j : ℚ) * t ^ j) (K + 1),
        sum_range_succ (fun j => c j * t ^ j) (K + 1), hcK]
      linear_combination ih
  have hstep2 : E ≤ r * t * A := by
    have h := habel N
    rw [sum_range_succ, heN, Nat.cast_zero, zero_mul, add_zero] at h
    have hsum : 0 ≤ ∑ j ∈ range (N + 1), c j * t ^ j :=
      sum_nonneg fun j _ => mul_nonneg (hc0 j) (pow_nonneg ht0 j)
    have hlast : 0 ≤ c N * t ^ (N + 1) := mul_nonneg (hc0 N) (pow_nonneg ht0 _)
    have h1t : 0 ≤ 1 - t := by linarith
    have := mul_nonneg h1t hsum
    rw [hA, hE]
    linarith
  -- Step 3: `(r t² - d t + 1) A ≥ 1`, `A ≥ 1`, and the value at `t = d / 2r`.
  have hA1 : 1 ≤ A := by
    have h := single_le_sum (f := fun j => (a j : ℚ) * t ^ j)
      (fun j _ => mul_nonneg (Nat.cast_nonneg _) (pow_nonneg ht0 j))
      (mem_range.mpr (by omega : 0 < N))
    simp only [ha0, Nat.cast_one, pow_zero, mul_one] at h
    exact h
  have hkey : 1 ≤ ((r : ℚ) * t ^ 2 - d * t + 1) * A := by
    have := mul_le_mul_of_nonneg_left hstep2 ht0
    nlinarith
  have hval : (r : ℚ) * t ^ 2 - d * t + 1 = 1 - (d : ℚ) ^ 2 / (4 * r) := by
    rw [ht]
    field_simp
    ring
  by_contra hcon
  have h4 : (4 * r : ℚ) ≤ (d : ℚ) ^ 2 := by exact_mod_cast (not_lt.mp hcon)
  have hneg : (r : ℚ) * t ^ 2 - d * t + 1 ≤ 0 := by
    rw [hval, sub_nonpos, le_div_iff₀ (by positivity)]
    linarith
  nlinarith

end EvensCohomology.GolodShafarevichBound

#print axioms EvensCohomology.GolodShafarevichBound.le_of_dim_count
#print axioms EvensCohomology.GolodShafarevichBound.golod_shafarevich
