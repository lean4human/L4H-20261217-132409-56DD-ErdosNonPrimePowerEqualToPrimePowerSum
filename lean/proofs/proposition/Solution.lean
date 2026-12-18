import Mathlib
import Target

private lemma primeFactors_228 : (228 : ℕ).primeFactors = {2, 3, 19} := by
  have h228 : (228 : ℕ) = 2 ^ 2 * 3 * 19 := by norm_num
  have h1 : (228 : ℕ).primeFactors = (2 ^ 2 * 3).primeFactors ∪ (19 : ℕ).primeFactors := by
    rw [h228]
    exact Nat.primeFactors_mul (by norm_num) (by norm_num)
  have h2 : (2 ^ 2 * 3 : ℕ).primeFactors = (2 ^ 2 : ℕ).primeFactors ∪ (3 : ℕ).primeFactors :=
    Nat.primeFactors_mul (by norm_num) (by norm_num)
  have hp2 : (2 ^ 2 : ℕ).primeFactors = {2} := by
    rw [Nat.primeFactors_pow 2 (by norm_num)]
    exact Nat.Prime.primeFactors (by norm_num)
  have hp3 : (3 : ℕ).primeFactors = {3} := Nat.Prime.primeFactors (by norm_num)
  have hp19 : (19 : ℕ).primeFactors = {19} := Nat.Prime.primeFactors (by norm_num)
  rw [h1, h2, hp2, hp3, hp19]
  ext p
  simp

private lemma log_2_228 : Nat.log 2 228 = 7 :=
  Nat.log_eq_iff (Or.inr ⟨by norm_num, by norm_num⟩) |>.mpr ⟨by norm_num, by norm_num⟩

private lemma log_3_228 : Nat.log 3 228 = 4 :=
  Nat.log_eq_iff (Or.inr ⟨by norm_num, by norm_num⟩) |>.mpr ⟨by norm_num, by norm_num⟩

private lemma log_19_228 : Nat.log 19 228 = 1 :=
  Nat.log_eq_iff (Or.inr ⟨by norm_num, by norm_num⟩) |>.mpr ⟨by norm_num, by norm_num⟩

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨228, by norm_num, ?_, ?_⟩
  · rw [primeFactors_228]
    decide
  · unfold erdos878PrimePowerSum
    rw [primeFactors_228]
    have hsum : ∑ p ∈ ({2, 3, 19} : Finset ℕ), p ^ Nat.log p 228 =
        2 ^ Nat.log 2 228 + 3 ^ Nat.log 3 228 + 19 ^ Nat.log 19 228 := by
      rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_singleton]
      ring
    rw [hsum, log_2_228, log_3_228, log_19_228]
    norm_num
