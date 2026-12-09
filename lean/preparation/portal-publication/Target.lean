import Mathlib

open scoped Classical

/-- A congruence with a positive modulus dividing m and an integer residue. -/
structure BorsPanarioWang631.MCongruence (m : ℕ) where
  a : ℕ
  b : ℤ
  one_le : 1 ≤ a
  dvd : a ∣ m

/-- Test a congruence on a standard representative. -/
def BorsPanarioWang631.MCongruence.Holds {m : ℕ}
    (c : BorsPanarioWang631.MCongruence m) (x : ℕ) : Prop :=
  (x : ℤ) ≡ c.b [ZMOD (c.a : ℤ)]

/-- Each nonempty class of representatives with the same truth values is a singleton. -/
def BorsPanarioWang631.SpansTrivial {m K : ℕ}
    (c : Fin K → BorsPanarioWang631.MCongruence m) : Prop :=
  ∀ x y : ℕ, x < m → y < m → (∀ j, (c j).Holds x ↔ (c j).Holds y) → x = y

/-- The least size of a family spanning the singleton partition for positive m. -/
noncomputable def BorsPanarioWang631.acTrivial (m : ℕ) : ℕ :=
  sInf {K : ℕ | ∃ c : Fin K → BorsPanarioWang631.MCongruence m,
    BorsPanarioWang631.SpansTrivial c}

/-- The affirmative proposition in Bors–Panario–Wang, Question 6.3.1. -/
def wishpool_target_prop : Prop :=
  0 < Filter.liminf
    (fun m : ℕ =>
      (((BorsPanarioWang631.acTrivial m : ℝ) /
        (Real.log m ^ 2 / Real.log (Real.log m)) : ℝ) : EReal))
    Filter.atTop
