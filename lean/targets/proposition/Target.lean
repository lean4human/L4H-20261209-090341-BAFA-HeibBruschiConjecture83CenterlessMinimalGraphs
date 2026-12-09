import Mathlib.Algebra.Lie.Abelian

open Module

variable {K L : Type} [Field K] [LieRing L] [LieAlgebra K L]

/- The definitions follow TrureTuring's HeibBruschiCenterlessIdealGraphRefutation
   at 837f9c718ae0607cf45876459311ba4677717d22 (Apache-2.0). -/

/-- Definition 16 and Eq. (7). `none` represents the zero output index. -/
def HeibBruschi83.IsAdmissible {n : ℕ} (b : Basis (Fin n) K L) : Prop :=
  ∃ (α : Fin n → Fin n → K) (δ : Fin n → Fin n → Option (Fin n)),
    (∀ j k, α j k = -α k j) ∧ (∀ j k, δ j k = δ k j) ∧
    (∀ j k, δ j k = none ↔ α j k = 0) ∧
    ∀ j k, ⁅b j, b k⁆ = α j k • (δ j k).elim 0 b

/-- Algorithm 1. An edge from `j` to `l` with label `k`. -/
def HeibBruschi83.Edge {n : ℕ} (b : Basis (Fin n) K L) (j k l : Fin n) : Prop :=
  ∃ κ : K, κ ≠ 0 ∧ ⁅b j, b k⁆ = κ • b l

/-- Definition 75. Every edge starting in `W` also ends in `W`. -/
def HeibBruschi83.IdealGraphProperty {n : ℕ} (b : Basis (Fin n) K L)
    (W : Set (Fin n)) : Prop :=
  ∀ j k l, HeibBruschi83.Edge b j k l → j ∈ W → l ∈ W

def HeibBruschi83.HasProperIdealGraphSubset {n : ℕ} (b : Basis (Fin n) K L) : Prop :=
  ∃ W : Set (Fin n), W.Nonempty ∧ W ≠ Set.univ ∧ HeibBruschi83.IdealGraphProperty b W

/-- Conjecture 83 over the field `K`, with an internal direct sum of Lie ideals. -/
def HeibBruschi83.conjectureOver (K : Type) [Field K] : Prop :=
  ∀ (L : Type) [LieRing L] [LieAlgebra K L] (n : ℕ) (b : Basis (Fin n) K L),
    HeibBruschi83.IsAdmissible b → LieAlgebra.center K L = ⊥ →
      ¬ HeibBruschi83.HasProperIdealGraphSubset b ∨
      ∃ (J : Type) (_ : DecidableEq J) (I : J → LieIdeal K L),
        DirectSum.IsInternal (fun j => ((I j : LieSubalgebra K L).toSubmodule)) ∧
        ∀ j, LieAlgebra.center K (I j) = ⊥ ∧
          ∀ (m : ℕ) (c : Basis (Fin m) K (I j)), HeibBruschi83.IsAdmissible c →
            ¬ HeibBruschi83.HasProperIdealGraphSubset c

/-- Heib–Bruschi Conjecture 83, arXiv:2601.16161v1, §IV.D, p. 48. -/
def wishpool_target_prop : Prop := ∀ (K : Type) [Field K] [CharZero K], HeibBruschi83.conjectureOver K
