import Mathlib.Analysis.Real.Sqrt

/-- Definition 29 of arXiv:1005.4218v1, p. 10. A single parameter works at every positive index. -/
def YoshidaRapidDecrease.RapidlyDecreasing (a : ℕ → ℝ) : Prop :=
  (∀ k : ℕ, 0 < a k) ∧
    ∃ α : ℝ,
      max 2 ((Real.sqrt 2 / 2) * (1 + Real.sqrt (1 + a 1))) ≤ α ∧
        ∀ k : ℕ, 1 ≤ k →
          a k ^ 2 ≥ α ^ 2 *
            (fun j : ℤ => if j < 0 then 0 else a (Int.toNat j)) ((k : ℤ) - 1) *
            (fun j : ℤ => if j < 0 then 0 else a (Int.toNat j)) ((k : ℤ) + 1)

/-- The coefficients of S_r[f] in Open Problem 5, p. 11. -/
noncomputable def YoshidaRapidDecrease.sCoeff (a : ℕ → ℝ) (r k : ℕ) : ℝ :=
  a k ^ 2 - (fun j : ℤ => if j < 0 then 0 else a (Int.toNat j)) ((k : ℤ) - (r : ℤ)) *
    (fun j : ℤ => if j < 0 then 0 else a (Int.toNat j)) ((k : ℤ) + (r : ℤ))

/-- Open Problem 5, with explicit nonemptiness of the input class as in the upstream claim. -/
def wishpool_target_prop : Prop :=
  (∃ a : ℕ → ℝ, YoshidaRapidDecrease.RapidlyDecreasing a) ∧
    ∀ a : ℕ → ℝ, YoshidaRapidDecrease.RapidlyDecreasing a →
      ∀ r : ℕ, 1 ≤ r → YoshidaRapidDecrease.RapidlyDecreasing (YoshidaRapidDecrease.sCoeff a r)
