-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Information.SignedPauliSumNormRefutation

open D5.S3.Quantum.Information
open D5.S3.Quantum.Information.StabilizerPairLocalUnitaryInequivalence
  (pauliMatrix tensorOp wordOp)
open D5.S3.Quantum.FiniteDimensional (qubitX qubitZ)

private theorem liabotroDigitMatrix_eq (d : ℕ) :
    pauliMatrix (SignedPauliSumNormRefutation.sigmaOfDigit d) =
      LiabotroSignedPauli.digitMatrix d := by
  rcases d with _ | _ | _ | d <;>
    first
    | rfl
    | ext i j
      fin_cases i <;> fin_cases j <;>
        norm_num [SignedPauliSumNormRefutation.sigmaOfDigit, pauliMatrix,
          LiabotroSignedPauli.digitMatrix, qubitX, qubitZ, Matrix.one_apply,
          Matrix.smul_apply, smul_eq_mul, Matrix.mul_apply, Fin.sum_univ_two]

private theorem liabotroSignedSum_eq (m : ℕ) (β : ℕ → Fin 2) :
    SignedPauliSumNormRefutation.signedPauliSum (m := m) β =
      LiabotroSignedPauli.signedSum m β := by
  simp only [SignedPauliSumNormRefutation.signedPauliSum, LiabotroSignedPauli.signedSum,
    LiabotroSignedPauli.word, wordOp, tensorOp, Matrix.of_apply, liabotroDigitMatrix_eq]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply SignedPauliSumNormRefutation.result
  intro m β
  rw [liabotroSignedSum_eq]
  exact h m β
