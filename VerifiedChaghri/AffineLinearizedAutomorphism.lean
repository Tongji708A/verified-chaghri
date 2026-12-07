import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring

namespace VerifiedChaghri.AffineLinearizedAutomorphism

/-- In characteristic `2`, the cross term `2xy` vanishes, so squaring is additive. -/
theorem char2_squaring_is_additive {R : Type*} [CommRing R]
    (h2 : ∀ z : R, (2 : R) * z = 0) (x y : R) :
    (x + y) ^ 2 = x ^ 2 + y ^ 2 := by
  have : (x + y) ^ 2 = x ^ 2 + y ^ 2 + (2 : R) * (x * y) := by ring
  rw [this, h2, add_zero]

/-- The fourth-power Frobenius is the square of the square map, hence additive in characteristic `2`. -/
theorem char2_fourth_power_is_additive {R : Type*} [CommRing R]
    (h2 : ∀ z : R, (2 : R) * z = 0) (x y : R) :
    (x + y) ^ 4 = x ^ 4 + y ^ 4 :=
  calc (x + y) ^ 4 = ((x + y) ^ 2) ^ 2 := by ring
    _ = (x ^ 2 + y ^ 2) ^ 2 := by rw [char2_squaring_is_additive h2]
    _ = (x ^ 2) ^ 2 + (y ^ 2) ^ 2 := char2_squaring_is_additive h2 _ _
    _ = x ^ 4 + y ^ 4 := by ring

/-- In `ZMod 2` the scalar `2` is zero, so the characteristic hypothesis holds. -/
theorem zmod2_two_mul_zero (z : ZMod 2) : (2 : ZMod 2) * z = 0 := by
  have h : (2 : ZMod 2) = 0 := by decide
  rw [h, zero_mul]

/-- A depth-zero linearized diffusion step `x ↦ a x^2 + b x` is additive in characteristic `2`. -/
theorem char2_linearized_diffusion_additive {R : Type*} [CommRing R]
    (h2 : ∀ z : R, (2 : R) * z = 0) (a b x y : R) :
    a * (x + y) ^ 2 + b * (x + y) = a * x ^ 2 + b * x + (a * y ^ 2 + b * y) := by
  rw [char2_squaring_is_additive h2, mul_add, mul_add, add_add_add_comm]

end VerifiedChaghri.AffineLinearizedAutomorphism
