namespace VerifiedChaghri.ExponentCoprimalityBijection

/-- Chaghri's global `GF(2^63)` permutation criterion: the S-box exponent
`2^5 + 1 = 33` is coprime to the multiplicative group order `2^63 - 1`. -/
theorem chaghri_exponent_33_coprime_to_gf_2_pow_63_group_order :
    Nat.gcd (2 ^ 5 + 1) (2 ^ 63 - 1) = 1 := by
  decide

/-- `2^2 + 1 = 5` is also coprime to `2^63 - 1` (`63` is not divisible by `4`),
and `(2^63 - 1) % 3 = 1` (`63` is odd, so `3` does not divide `2^63 - 1`). -/
theorem explicit_inverse_exponent_exists_mod_2_pow_63_minus_1 :
    Nat.gcd (2 ^ 2 + 1) (2 ^ 63 - 1) = 1 ∧ (2 ^ 63 - 1) % 3 = 1 := by
  decide

/-- Joint Chaghri criterion on `GF(2^63)`: both S-box exponents `2^5 + 1` and
`2^2 + 1` are coprime to the multiplicative group order, and that order is
`1` modulo `3`. -/
theorem chaghri_gf_2_pow_63_permutation_criterion :
    Nat.gcd (2 ^ 5 + 1) (2 ^ 63 - 1) = 1 ∧
      Nat.gcd (2 ^ 2 + 1) (2 ^ 63 - 1) = 1 ∧
      (2 ^ 63 - 1) % 3 = 1 := by
  decide

end VerifiedChaghri.ExponentCoprimalityBijection
