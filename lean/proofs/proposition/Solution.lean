-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Arith.Congruence.BorsPanarioWangArithmeticComplexity

open D5.S3.Arith.Congruence.BorsPanarioWangArithmeticComplexity

/-- Copying the four fields of each congruence preserves all test truth values. -/
private theorem bpw631_acTrivial_eq (m : ℕ) :
    BorsPanarioWang631.acTrivial m = acTrivial m := by
  unfold BorsPanarioWang631.acTrivial acTrivial
  refine congrArg (fun sizes : Set ℕ => sInf sizes) ?_
  apply Set.ext
  intro K
  change (∃ family : Fin K → BorsPanarioWang631.MCongruence m,
    BorsPanarioWang631.SpansTrivial family) ↔
    (∃ family : Fin K → MCongruence m, SpansTrivial family)
  constructor
  · rintro ⟨family, separates⟩
    refine ⟨fun j => ⟨(family j).a, (family j).b, (family j).one_le, (family j).dvd⟩, ?_⟩
    intro x y hx hy agrees
    exact separates x y hx hy agrees
  · rintro ⟨family, separates⟩
    refine ⟨fun j => ⟨(family j).a, (family j).b, (family j).one_le, (family j).dvd⟩, ?_⟩
    intro x y hx hy agrees
    exact separates x y hx hy agrees

theorem wishpool_solution : wishpool_target_prop := by
  have h : BorsPanarioWang631.acTrivial = acTrivial := funext bpw631_acTrivial_eq
  unfold wishpool_target_prop
  rw [h]
  exact D5.S3.Arith.Congruence.BorsPanarioWangArithmeticComplexity.result
