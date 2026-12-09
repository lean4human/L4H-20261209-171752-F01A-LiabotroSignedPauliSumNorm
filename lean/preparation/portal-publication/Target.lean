import Mathlib

open scoped BigOperators Matrix.Norms.L2Operator

/-- The single-qubit matrices for the base-four digits 0, 1, 2, 3. -/
noncomputable def LiabotroSignedPauli.digitMatrix : ℕ → Matrix (Fin 2) (Fin 2) ℂ
  | 0 => 1
  | 1 => !![0, 1; 1, 0]
  | 2 => !![0, -Complex.I; Complex.I, 0]
  | _ => !![1, 0; 0, -1]

/-- The tensor product of Pauli matrices specified by the digits of k. -/
noncomputable def LiabotroSignedPauli.word (m k : ℕ) :
    Matrix (Fin m → Fin 2) (Fin m → Fin 2) ℂ :=
  Matrix.of fun x y =>
    ∏ i : Fin m, LiabotroSignedPauli.digitMatrix (k / 4 ^ (i : ℕ) % 4) (x i) (y i)

/-- The signed sum of all nonidentity Pauli words in Eq. (75). -/
noncomputable def LiabotroSignedPauli.signedSum (m : ℕ) (β : ℕ → Fin 2) :
    Matrix (Fin m → Fin 2) (Fin m → Fin 2) ℂ :=
  ∑ k ∈ Finset.Ico 1 (4 ^ m), ((-1 : ℂ) ^ (β k : ℕ)) • LiabotroSignedPauli.word m k

/-- Liabøtrø's operator norm conjecture, arXiv:1607.02667v2, Eq. (78). -/
def wishpool_target_prop : Prop :=
  ∀ (m : ℕ) (β : ℕ → Fin 2),
    ‖LiabotroSignedPauli.signedSum m β‖ ≤ (Real.sqrt 3 + 1) ^ m - 1
