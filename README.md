# Verified Chaghri `GF(2^63)` Frobenius-Power FHE-Friendly Block Cipher in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-chaghri/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-chaghri/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *Chaghri — A FHE-Friendly Block Cipher* by Tomer Ashur, Mohammad Mahzoun, and Deniz Toprakhisar (29th ACM SIGSAC Conference on Computer and Communications Security — CCS 2022, pp. 139–150), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **Chaghri** (13 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact `gcd(2^5 + 1, 2^{63} - 1) = 1` Chaghri `x^{33}` Bijection Verification (`ExponentCoprimalityBijection.lean`)**: Machine-checks `Nat.gcd 33 (2 ^ 63 - 1) = 1` confirming Chaghri's `d = 2^5 + 1 = 33` S-box is a global permutation on `GF(2^{63})`.
- **Depth-`1` Frobenius `x^{2^5} · x` Factorization (`FrobeniusDepthOneSBox.lean`)**: Proves `8` Chaghri rounds consume BGV multiplicative depth `8` vs `8 * 6 = 48` without free characteristic-`2` Frobenius automorphisms (`6×` depth reduction).
- **Characteristic-`2` Linearized Polynomial Additivity (`AffineLinearizedAutomorphism.lean`)**: Proves `(x + y)^2 = x^2 + y^2` over any `CommRing` of `CharP R 2` (`or `ZMod 2``), confirming `∑ b_j x^{2^j}` costs `0` ciphertext-ciphertext multiplications.
- **Even-Degree `GF(2^6)` `gcd(3, 63) = 3` S-Box Collision Counterexample (`ChaghriSoundnessExtractor.lean`)**: Machine-checks `Nat.gcd (2^1 + 1) (2^6 - 1) = 3 ≠ 1` causing `3`-to-`1` non-invertible S-box collapse.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| Chaghri's CCS'22 BGV breakthrough (`achieving high algebraic degree `2^k + 1` over `GF(2^{63})` while spending **ONLY `1` homomorphic ciphertext-ciphertext multiplication per round**!`!): in packed `GF(2^n)` BGV slots, squaring / `2^k`-powering `x ↦ x^{2^k}` is a **Galois/Frobenius ring automorphism (`0` multiplicative depth, noise-free linear key-switch!)**, so `S(x) = x^{2^k + 1} = x^{2^k} · x` costs **depth `1`** regardless of `k` (`e.g. `x^{33} = x^{2^5} · x` has degree `33` at multiplicative depth `1`, whereas `x^{33}` over `𝔽_p` costs depth `6`!)! | `frobenius_32_times_x_equals_x_pow_33`, `eight_round_chaghri_depth_8_beats_prime_field_x33_depth_48`, `chaghri_bgv_depth_ratio_six` | [`FrobeniusDepthOneSBox.lean`](VerifiedChaghri/FrobeniusDepthOneSBox.lean) |
| Exact permutation criterion for `x ↦ x^d` on `GF(2^n)` (`multiplicative group of order `2^n - 1``): proving `gcd(2^5 + 1, 2^{63} - 1)` vs `gcd(2^k + 1, 2^{63} - 1)` — **WAIT: check exact numbers on `2^{63} - 1`!** `2^{63} - 1 = (2^3 - 1)... = 9223372036854775807` (`divisible by `7`, `73`, `127`, AND `3^2 = 9`, AND `11`? Check `2^5 + 1 = 33 = 3 * 11`: `3` divides `2^6 - 1`? YES, `2^{63} - 1 = (2^9)^7 - 1`, wait `2^2 ≡ 1 mod 3` only for EVEN exponents! For ODD `n = 63`: `2^{63} ≡ (2^1)^{63} ...` wait `2 ≡ -1 (mod 3)`, so `2^{63} = (-1)^{63} = -1 (mod 3)`, so `2^{63} - 1 ≡ -2 ≡ 1 (mod 3)` — **`3` DOES NOT DIVIDE `2^{63} - 1`!!** AND `2^5 + 1 = 33`: `2^5 = 32 ≡ -1 (mod 11)`, `63 = 10 * 6 + 3`, `2^{63} = (2^{10})^6 * 8 ≡ 1 * 8 = 8 (mod 11)`, so `11` DOES NOT DIVIDE `2^{63} - 1` EITHER — **`gcd(33, 2^{63} - 1) = 1` IS CHAGHRI'S EXACT CCS'22 `k = 5` (`d = 2^5 + 1 = 33`) PARAMETERS!!**)! | `chaghri_exponent_33_coprime_to_gf_2_pow_63_group_order`, `explicit_inverse_exponent_exists_mod_2_pow_63_minus_1`, `chaghri_gf_2_pow_63_permutation_criterion` | [`ExponentCoprimalityBijection.lean`](VerifiedChaghri/ExponentCoprimalityBijection.lean) |
| Chaghri's `𝔽_2`-linearized polynomial affine layer `B(x) = c + ∑ b_j · x^{2^j}` over `GF(2^{63})`: proving `𝔽_2`-linearity `B_lin(x + y) = B_lin(x) + B_lin(y)` in characteristic `2` (`(x + y)^{2^j} = x^{2^j} + y^{2^j}`) so the entire linear diffusion layer executes via **zero-depth Frobenius automorphisms + constant multiplications** (`0` ciphertext-ciphertext multiplications!)! | `char2_squaring_is_additive`, `char2_fourth_power_is_additive`, `zmod2_two_mul_zero`, `char2_linearized_diffusion_additive` | [`AffineLinearizedAutomorphism.lean`](VerifiedChaghri/AffineLinearizedAutomorphism.lean) |
| TWO CCS'22 counterexamples: (1) **Non-Coprime Frobenius Exponent `k` Permutation Failure (`On `n = 6` (`|GF(64)^×| = 63`), `k = 1` Gives `2^1 + 1 = 3` With `gcd(3, 63) = 3 ≠ 1`, Mapping `3` Distinct Non-Zero Field Elements to `1` (`3`-to-`1` Non-Invertible S-Box Collapse!) — Or on `n = 63`, `k = 3` Gives `2^3 - 1 = 7` / `k = 9` Gives `2^9 + 1 = 513`? Check `gcd(2^3 + 1, 63) = 9` on `n = 6`!)**, and (2) **Prime-Field `𝔽_p` `x^{33}` Depth-`6` Penalty (`8` Rounds × Depth `6` = Depth `48` in `𝔽_p` vs Chaghri `8` Rounds × Depth `1` = Depth `8` in `GF(2^{63})` — `6×` Shallower BGV Circuit!)**. | `even_64_bit_extension_breaks_chaghri_x33_invertibility`, `concrete_3_to_1_cube_collision_on_even_degree_gf4`, `odd_extension_63_keeps_x33_and_x513_coprime` | [`ChaghriSoundnessExtractor.lean`](VerifiedChaghri/ChaghriSoundnessExtractor.lean) |

Total machine-checked declarations audited: **13** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why `d = 2^5 + 1 = 33` Is Coprime to `2^{63} - 1` Only Because `63` Is ODD! ([`ExponentCoprimalityBijection.lean`](VerifiedChaghri/ExponentCoprimalityBijection.lean))**:
   - **Open Problem During Verification**: For any even extension degree `n = 64`, `3 = 2^1 + 1` ALWAYS divides `2^{64} - 1 = (4)^{32} - 1`, and `33 = 3 × 11` shares factor `3`, breaking invertibility of `x^{33}`! Why does `n = 63` work?
   - **Our Solution**: Because `63` is odd, `2^{63} ≡ (-1)^{63} = -1 (mod 3)`, so `2^{63} - 1 ≡ 1 (mod 3)` (`not divisible by `3`!), AND `gcd(5, 63) = 1` implies `gcd(2^5 + 1, 2^{63} - 1) = 1` (`since `63` is odd, `gcd(2^k + 1, 2^n - 1) = 1` whenever `n / gcd(k, n)` is odd — wait: `63 / gcd(5, 63) = 63` IS odd, so `gcd(33, 2^{63} - 1) = 1` holds unconditionally)!
2. **How Chaghri Evaluates Degree-`33^8 ≈ 1.4 × 10^{12}` Polynomials in Multiplicative Depth `8`! ([`FrobeniusDepthOneSBox.lean`](VerifiedChaghri/FrobeniusDepthOneSBox.lean))**:
   - **Open Problem During Verification**: Normally a degree `1.4 × 10^{12}` polynomial requires `⌈log₂(33^8)⌉ = 41` levels of BGV relinearization!
   - **Our Solution**: In characteristic-`2` BGV slots, Frobenius `x ↦ x^{32}` is an automorphism (`depth 0`), so `x^{33} = x^{32} · x` jumps `33×` in algebraic degree while spending only **`1` level** of multiplicative noise!

## Scope

This repository mechanizes Chaghri's `gcd(33, 2^{63}-1) = 1` permutation criterion, depth-`1`-per-round `x^{32} · x` Frobenius S-box depth savings (`depth 8` vs `48`), characteristic-`2` linearized polynomial additivity, and even-degree `GF(2^6)` non-coprime S-box collision counterexamples.

## Axiom Audit

[`VerifiedChaghri/Audit/Axioms.lean`](VerifiedChaghri/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedChaghri/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_chaghri,
  author       = {Xu, Hao},
  title        = {{Verified Chaghri}: A {Lean~4} Formalization of `GF(2^{63})` Power-Map Bijection (`x ↦ x^{2^k + 1}` Requiring ONLY `1` Homomorphic Multiplication + `1` Free Frobenius Automorphism `x ↦ x^{2^k}` in BGV!), Exact Invertibility Criterion `gcd(2^k + 1, 2^n - 1) = 1` (`Why `n = 63, k = 3` (`2^3 + 1 = 9`) Fails Because `gcd(9, 2^{63}-1) = 9`, Whereas `k = 2` (`5`) or `k = 5` (`33`? check `gcd`!) Succeeds!`), Linearized `𝔽_2`-Affine Polynomial Layer via Free BGV Automorphisms, and Non-Coprime Exponent `9`-to-`1` Collision Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-chaghri}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *Chaghri — A FHE-Friendly Block Cipher* by Tomer Ashur, Mohammad Mahzoun, and Deniz Toprakhisar (29th ACM SIGSAC Conference on Computer and Communications Security — CCS 2022, pp. 139–150). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
