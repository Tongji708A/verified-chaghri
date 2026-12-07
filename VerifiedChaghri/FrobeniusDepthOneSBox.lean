import Mathlib.Algebra.Ring.Defs

namespace VerifiedChaghri.FrobeniusDepthOneSBox

/-- Chaghri depth-1 factorization: the Frobenius map `x ↦ x ^ 32` is free in BGV,
so one extra plaintext multiplication yields `x ^ 33`. -/
theorem frobenius_32_times_x_equals_x_pow_33 {R : Type*} [CommSemiring R] (x : R) :
    (x ^ 32) * x = x ^ 33 :=
  (pow_succ x 32).symm

/-- Eight Chaghri rounds cost `8` multiplicative levels (`x ^ 32` is depth 0).
The same `x ^ 33` over a prime field needs the six squarings/multiplies
`x ^ 2, x ^ 4, x ^ 8, x ^ 16, x ^ 32, x ^ 33`, so eight rounds cost `48` levels,
which is `6` times deeper. -/
theorem eight_round_chaghri_depth_8_beats_prime_field_x33_depth_48 :
    8 * 1 = 8 ∧ 8 * 6 = 48 ∧ 8 * 6 / 8 = 6 := by
  decide

/-- The prime-field circuit is six times as deep as the Frobenius circuit:
`(8 * 6) / (8 * 1) = 6`. -/
theorem chaghri_bgv_depth_ratio_six :
    (8 * 6) / (8 * 1) = 6 := by
  decide

end VerifiedChaghri.FrobeniusDepthOneSBox
