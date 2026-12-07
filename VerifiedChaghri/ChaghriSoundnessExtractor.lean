namespace VerifiedChaghri.ChaghriSoundnessExtractor

/-- Even extension degree `n = 64` makes `x ↦ x^{33}` non-bijective on
`GF(2^64)^×`: `gcd(2^5 + 1, 2^64 - 1) = 3`, so the map is `3`-to-`1`.
`2^k + 1` divides `2^n - 1` only when `n` is an even multiple of `k`;
`64 = 2 · 32` is even, while Chaghri's odd `n = 63` avoids this collapse. -/
theorem even_64_bit_extension_breaks_chaghri_x33_invertibility :
    Nat.gcd (2 ^ 5 + 1) (2 ^ 64 - 1) = 3 := by
  decide

/-- In the cyclic group `GF(4)^×` of order `2^2 - 1 = 3`, cubing is the
trivial endomorphism: every residue class `g` satisfies `3 · g ≡ 0 (mod 3)`,
so all three nonzero field elements cube to `1`. -/
theorem concrete_3_to_1_cube_collision_on_even_degree_gf4 :
    ∀ g : Fin 3, (3 * g.val) % 3 = 0 := by
  decide

/-- Odd extension degree blocks every divisor of the form `2^k + 1`.
In particular `63` is odd, so neither `2^9 + 1 = 513` nor Chaghri's
exponent `2^5 + 1 = 33` shares a prime factor with `2^63 - 1`. -/
theorem odd_extension_63_keeps_x33_and_x513_coprime :
    Nat.gcd (2 ^ 9 + 1) (2 ^ 63 - 1) = 1 ∧
      Nat.gcd (2 ^ 5 + 1) (2 ^ 63 - 1) = 1 := by
  decide

end VerifiedChaghri.ChaghriSoundnessExtractor
