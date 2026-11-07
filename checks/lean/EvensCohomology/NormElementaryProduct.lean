import Mathlib.Algebra.CharP.Frobenius
import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Roots

/-!
# The product of the `p` lines `η - i ξ` in characteristic `p`

Section 6.3, proof of Proposition 6.3.1 (`prop:norm-elementary`), p. 63:
the norm `N_(F -> E)(χ)` is divisible by each `η - i ξ`, `i = 0, …, p - 1`,
"hence, it is divisible by their product, which is
`∏_(i=0)^(p-1) (η - i ξ) = η^p - ξ^(p-1) η`"; the same identity is used
again in the proof of Corollary 6.3.2 (`cor:norm-product`), p. 64.

Notation.  `p` is a prime (`Fact p.Prime`).  The book's `ξ = χ × 1` and
`η = 1 × χ` in `H^2(E, ℤ)` are elements `ξ η` of a commutative ring `R` of
characteristic `p` (`CharP R p`); in the book this ring is the subring
`S_ℤ(Ê)`, which in positive degrees is the symmetric algebra `F_p[ξ, η]` of
the `F_p`-vector space `Ê` with basis `{ξ, η}` (Section 3.5, recalled on
p. 63).  The integer `i` acts through `ℕ → R` (`prod_range`, the book's
indexing `i = 0, …, p - 1`) or through `ZMod p → R` (`prod_zmod`, `i ∈ F_p`).

* `zmod_pow_prime`: `a^p = a` for `a ∈ ZMod p` (Fermat; Frobenius fixes the
  image of `ℕ`).
* `universal`: the identity in `F_p[x][Y]` with `ξ = x`, `η = Y`: both sides
  are monic of degree `p` in `Y` over the domain `F_p[x]` and vanish at the
  `p` distinct points `Y = a x`, `a ∈ F_p`.
* `prod_zmod`: `∏_(a ∈ F_p) (η - a ξ) = η^p - ξ^(p-1) η` in every commutative
  ring of characteristic `p`, by specializing `universal`.
* `prod_range`: the book's display, `∏_(i=0)^(p-1) (η - i ξ) = η^p - ξ^(p-1) η`.

Not covered: the cohomological part of the proof — the Künneth description of
`H^(2p)(G, ℤ)`, the identification of `S_ℤ(Ê)` with `F_p[ξ, η]` in positive
degrees (taken from Section 3.5), the double coset formula, the principal
ideals `Ker res_(E -> F_i) ∩ S_ℤ(Ê) = (η - i ξ)`, the divisibility of the norm
by the product and the constant `c ≡ 1 mod p`; in Corollary 6.3.2, that the
`η - i ξ` are exactly the classes restricting to `χ`.  The identity is also
checked for `p ≤ 13` in `checks/sage/ch1-6.py`.
-/

namespace EvensCohomology.NormElementaryProduct

open Polynomial

variable {p : ℕ} [hp : Fact p.Prime]

/-- Fermat's little theorem in `ZMod p`, from the Frobenius endomorphism. -/
theorem zmod_pow_prime (a : ZMod p) : a ^ p = a := by
  have h := map_natCast (frobenius (ZMod p) p) a.val
  rwa [frobenius_def, ZMod.natCast_zmod_val] at h

/-- The identity in the polynomial ring `F_p[x][Y]`, `ξ = x`, `η = Y`. -/
theorem universal :
    (∏ a : ZMod p, (X - C (C a * X)) : (ZMod p)[X][X])
      = X ^ p - C (X ^ (p - 1)) * X := by
  have hp1 : 1 < p := hp.out.one_lt
  set L : (ZMod p)[X][X] := ∏ a : ZMod p, (X - C (C a * X)) with hLdef
  set G : (ZMod p)[X][X] := X ^ p - C (X ^ (p - 1)) * X with hGdef
  have hL : L.Monic := monic_prod_of_monic _ _ fun a _ => monic_X_sub_C _
  have hLdeg : L.natDegree = p := by
    rw [hLdef, natDegree_prod_of_monic _ _ fun a _ => monic_X_sub_C _]
    simp only [natDegree_X_sub_C, Finset.sum_const, Finset.card_univ, ZMod.card,
      smul_eq_mul, mul_one]
  have hlow : (C (X ^ (p - 1) : (ZMod p)[X]) * X : (ZMod p)[X][X]).degree < p :=
    lt_of_le_of_lt (degree_C_mul_X_le _) (by exact_mod_cast hp1)
  have hG : G.Monic := monic_X_pow_sub hlow
  have hGdeg : G.natDegree = p := by
    rw [hGdef, natDegree_sub_eq_left_of_natDegree_lt]
    · exact natDegree_X_pow p
    · rw [natDegree_X_pow]
      exact (natDegree_C_mul_le _ _).trans_lt (by rw [natDegree_X]; exact hp1)
  -- The difference has degree `< p` and vanishes at the `p` points `a x`.
  have hdeg : (G - L).natDegree < p := by
    by_cases h0 : G - L = 0
    · rw [h0, natDegree_zero]
      exact hp.out.pos
    · have hlt : (G - L).degree < G.degree :=
        degree_sub_lt_left (by rw [degree_eq_natDegree hG.ne_zero,
            degree_eq_natDegree hL.ne_zero, hGdeg, hLdeg])
          hG.ne_zero (hG.leadingCoeff.trans hL.leadingCoeff.symm)
      have h := natDegree_lt_natDegree h0 hlt
      rwa [hGdeg] at h
  have hinj : Function.Injective fun a : ZMod p => (C a * X : (ZMod p)[X]) :=
    fun a b h => C_injective (mul_right_cancel₀ X_ne_zero h)
  have hroot : ∀ a : ZMod p, (G - L).eval (C a * X) = 0 := by
    intro a
    have hLa : L.eval (C a * X) = 0 := by
      rw [hLdef, eval_prod]
      exact Finset.prod_eq_zero (Finset.mem_univ a) (by simp)
    have hGa : G.eval (C a * X) = 0 := by
      have hXp : (X : (ZMod p)[X]) ^ p = X ^ (p - 1) * X := by
        rw [← pow_succ, Nat.sub_add_cancel hp.out.one_le]
      simp only [hGdef, eval_sub, eval_pow, eval_mul, eval_C, eval_X]
      rw [mul_pow, ← C_pow, zmod_pow_prime, hXp]
      ring
    rw [eval_sub, hGa, hLa, sub_zero]
  have h := eq_zero_of_natDegree_lt_card_of_eval_eq_zero (G - L) hinj hroot
    (by rw [ZMod.card]; exact hdeg)
  exact (sub_eq_zero.mp h).symm

/-- `∏_(a ∈ F_p) (η - a ξ) = η^p - ξ^(p-1) η` in a commutative ring of
characteristic `p`. -/
theorem prod_zmod {R : Type*} [CommRing R] [CharP R p] (ξ η : R) :
    ∏ a : ZMod p, (η - (ZMod.cast a : R) * ξ) = η ^ p - ξ ^ (p - 1) * η := by
  let ψ : (ZMod p)[X] →+* R := eval₂RingHom (ZMod.castHom (dvd_refl p) R) ξ
  have h := congrArg (eval₂ ψ η) (universal (p := p))
  simpa [eval₂_finsetProd, eval₂_pow, ψ] using h

/-- The book's display: `∏_(i=0)^(p-1) (η - i ξ) = η^p - ξ^(p-1) η` in a
commutative ring of characteristic `p`. -/
theorem prod_range {R : Type*} [CommRing R] [CharP R p] (ξ η : R) :
    ∏ i ∈ Finset.range p, (η - (i : R) * ξ) = η ^ p - ξ ^ (p - 1) * η := by
  rw [← prod_zmod ξ η]
  refine Finset.prod_nbij' (fun i => (i : ZMod p)) (fun a => a.val)
    (fun _ _ => Finset.mem_univ _) (fun a _ => Finset.mem_range.mpr (ZMod.val_lt a))
    (fun i hi => ZMod.val_cast_of_lt (Finset.mem_range.mp hi))
    (fun a _ => ZMod.natCast_zmod_val a) (fun i _ => by rw [ZMod.cast_natCast (dvd_refl p)])

end EvensCohomology.NormElementaryProduct

#print axioms EvensCohomology.NormElementaryProduct.zmod_pow_prime
#print axioms EvensCohomology.NormElementaryProduct.universal
#print axioms EvensCohomology.NormElementaryProduct.prod_zmod
#print axioms EvensCohomology.NormElementaryProduct.prod_range
