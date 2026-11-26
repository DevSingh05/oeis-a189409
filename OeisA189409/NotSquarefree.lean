import FormalConjectures.OEIS.«189409»

/-!
# OEIS A189409 is not always squarefree

`a n = (Nat.kthPrimorial n)^2 + 1`.  John M. Campbell (2011) asked whether every term is squarefree.
It is not: `a 9 = 223092870^2 + 1 = 49770428644836901 = 29^2 * 53 * 1116604864937`.
-/

namespace OeisA189409

/-- The first nine primes, as values of `Nat.nth Nat.Prime`. -/
private theorem nth_prime_lt_nine :
    (Nat.nth Nat.Prime 0, Nat.nth Nat.Prime 1, Nat.nth Nat.Prime 2, Nat.nth Nat.Prime 3,
      Nat.nth Nat.Prime 4, Nat.nth Nat.Prime 5, Nat.nth Nat.Prime 6, Nat.nth Nat.Prime 7,
      Nat.nth Nat.Prime 8) = (2, 3, 5, 7, 11, 13, 17, 19, 23) := by
  have h (p : ℕ) (hp : p.Prime) : Nat.nth Nat.Prime (Nat.count Nat.Prime p) = p :=
    Nat.nth_count hp
  have h2 := h 2 (by norm_num); have h3 := h 3 (by norm_num); have h5 := h 5 (by norm_num)
  have h7 := h 7 (by norm_num); have h11 := h 11 (by norm_num); have h13 := h 13 (by norm_num)
  have h17 := h 17 (by norm_num); have h19 := h 19 (by norm_num); have h23 := h 23 (by norm_num)
  have c2 : Nat.count Nat.Prime 2 = 0 := by decide
  have c3 : Nat.count Nat.Prime 3 = 1 := by decide
  have c5 : Nat.count Nat.Prime 5 = 2 := by decide
  have c7 : Nat.count Nat.Prime 7 = 3 := by decide
  have c11 : Nat.count Nat.Prime 11 = 4 := by decide
  have c13 : Nat.count Nat.Prime 13 = 5 := by decide
  have c17 : Nat.count Nat.Prime 17 = 6 := by decide
  have c19 : Nat.count Nat.Prime 19 = 7 := by decide
  have c23 : Nat.count Nat.Prime 23 = 8 := by decide
  rw [c2] at h2; rw [c3] at h3; rw [c5] at h5; rw [c7] at h7; rw [c11] at h11
  rw [c13] at h13; rw [c17] at h17; rw [c19] at h19; rw [c23] at h23
  rw [h2, h3, h5, h7, h11, h13, h17, h19, h23]

theorem kthPrimorial_nine : Nat.kthPrimorial 9 = 223092870 := by
  have h := nth_prime_lt_nine
  simp only [Prod.mk.injEq] at h
  obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8⟩ := h
  simp [Nat.kthPrimorial, Finset.prod_range_succ, h0, h1, h2, h3, h4, h5, h6, h7, h8]

theorem a_nine : a 9 = 49770428644836901 := by
  simp [a, kthPrimorial_nine]

/-- **Answer to Campbell's question: no.** `29^2 ∣ a 9`. -/
theorem not_forall_squarefree : ¬ ∀ n : ℕ, Squarefree (a n) := by
  intro h
  have h9 : Squarefree (49770428644836901 : ℕ) := a_nine ▸ h 9
  have hdvd : (29 : ℕ) * 29 ∣ 49770428644836901 := by decide
  exact absurd (h9 29 hdvd) (by decide)

end OeisA189409

#print axioms OeisA189409.not_forall_squarefree
