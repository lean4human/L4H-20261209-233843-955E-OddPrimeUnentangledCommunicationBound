import Mathlib

open scoped BigOperators ComplexOrder

noncomputable def OddPrimeUnentangledCommunication.tensor {m n : ℕ} (A : Matrix (Fin m) (Fin m) ℂ)
    (B : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin (m * n)) (Fin (m * n)) ℂ :=
  Matrix.reindex finProdFinEquiv finProdFinEquiv (Matrix.kronecker A B)

noncomputable def OddPrimeUnentangledCommunication.phase {d : ℕ} (s : ZMod d) (z : Option (ZMod d))
    (x : ZMod d × ZMod d) : ZMod d :=
  z.elim (s * x.1) (fun t => x.2 - 2 * s * t * x.1)

noncomputable def OddPrimeUnentangledCommunication.win {d : ℕ} (z : Option (ZMod d))
    (x y : ZMod d × ZMod d) : ZMod d :=
  OddPrimeUnentangledCommunication.phase 1 z x + OddPrimeUnentangledCommunication.phase (-1) z y

def OddPrimeUnentangledCommunication.Valid {d : ℕ} [NeZero d]
    (α β : ZMod d × ZMod d → Matrix (Fin d) (Fin d) ℂ)
    (M : Option (ZMod d) → ZMod d → Matrix (Fin (d * d)) (Fin (d * d)) ℂ) : Prop :=
  (∀ x, (α x).PosSemidef ∧ Matrix.trace (α x) = 1) ∧
  (∀ y, (β y).PosSemidef ∧ Matrix.trace (β y) = 1) ∧
  (∀ z c, (M z c).PosSemidef) ∧ (∀ z, ∑ c : ZMod d, M z c = 1)

noncomputable def OddPrimeUnentangledCommunication.score {d : ℕ} [NeZero d]
    (α β : ZMod d × ZMod d → Matrix (Fin d) (Fin d) ℂ)
    (M : Option (ZMod d) → ZMod d → Matrix (Fin (d * d)) (Fin (d * d)) ℂ) : ℝ :=
  (1 / ((d : ℝ) ^ 4 * ((d : ℝ) + 1))) *
    ∑ x : ZMod d × ZMod d, ∑ y : ZMod d × ZMod d, ∑ z : Option (ZMod d),
      (Matrix.trace (OddPrimeUnentangledCommunication.tensor (α x) (β y) *
        M z (OddPrimeUnentangledCommunication.win z x y))).re

noncomputable def OddPrimeUnentangledCommunication.mixtureScore {d L : ℕ} [NeZero d] (q : Fin L → ℝ)
    (α β : Fin L → ZMod d × ZMod d → Matrix (Fin d) (Fin d) ℂ)
    (M : Fin L → Option (ZMod d) → ZMod d → Matrix (Fin (d * d)) (Fin (d * d)) ℂ) : ℝ :=
  ∑ l : Fin L, q l * OddPrimeUnentangledCommunication.score (α l) (β l) (M l)

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (hp : d.Prime), Odd d →
    letI : NeZero d := ⟨hp.ne_zero⟩
    ((∀ α β M, OddPrimeUnentangledCommunication.Valid (d := d) α β M →
        OddPrimeUnentangledCommunication.score (d := d) α β M ≤ 2 / ((d : ℝ) + 1)) ∧
     (∀ (L : ℕ) (q : Fin L → ℝ) α β M, (∀ l, 0 ≤ q l) → ∑ l, q l = 1 →
        (∀ l, OddPrimeUnentangledCommunication.Valid (d := d) (α l) (β l) (M l)) →
          OddPrimeUnentangledCommunication.mixtureScore (d := d) q α β M ≤ 2 / ((d : ℝ) + 1))) ∧
    (∃ α β M, OddPrimeUnentangledCommunication.Valid (d := d) α β M ∧
      OddPrimeUnentangledCommunication.score (d := d) α β M = 2 / ((d : ℝ) + 1))
