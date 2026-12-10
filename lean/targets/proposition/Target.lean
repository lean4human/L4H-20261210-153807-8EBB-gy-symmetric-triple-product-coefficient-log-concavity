import Mathlib

def GyC51Target.inputPrefix (x : ℕ → Polynomial ℝ) (m : ℕ) (i : Fin m) : Polynomial ℝ :=
  x (i.val + 1)

def GyC51Target.qLe (f g : Polynomial ℝ) : Prop :=
  ∀ k : ℕ, 0 ≤ (g - f).coeff k

def GyC51Target.StronglyQLogConcave (x : ℕ → Polynomial ℝ) : Prop :=
  ∀ i r : ℕ, i ≤ r → GyC51Target.qLe (x i * x (r + 1)) (x (i + 1) * x r)

noncomputable def GyC51Target.e (x : ℕ → Polynomial ℝ) (m d : ℕ) : Polynomial ℝ :=
  MvPolynomial.eval (GyC51Target.inputPrefix x m)
    (MvPolynomial.esymm (Fin m) (Polynomial ℝ) d)

noncomputable def GyC51Target.h (x : ℕ → Polynomial ℝ) (m d : ℕ) : Polynomial ℝ :=
  MvPolynomial.eval (GyC51Target.inputPrefix x m)
    (MvPolynomial.hsymm (Fin m) (Polynomial ℝ) d)

noncomputable def GyC51Target.E (x : ℕ → Polynomial ℝ) (n p j : ℕ) : Polynomial ℝ :=
  GyC51Target.e x n (n - p) * GyC51Target.e x p (p - j) *
      GyC51Target.e x (n - 1) (n - j) -
    GyC51Target.e x (n - 1) (n - p) * GyC51Target.e x (p - 1) (p - j) *
      GyC51Target.e x n (n - j)

noncomputable def GyC51Target.H (x : ℕ → Polynomial ℝ) (n p j : ℕ) : Polynomial ℝ :=
  GyC51Target.h x p (n - p) * GyC51Target.h x j (p - j) *
      GyC51Target.h x (j + 1) (n - j) -
    GyC51Target.h x (p + 1) (n - p) * GyC51Target.h x (j + 1) (p - j) *
      GyC51Target.h x j (n - j)

def GyC51Target.CoeffLogConcave (f : Polynomial ℝ) : Prop :=
  ∀ k : ℕ, 1 ≤ k → k < f.natDegree →
    0 ≤ f.coeff k ^ 2 - f.coeff (k - 1) * f.coeff (k + 1)

def wishpool_target_prop : Prop :=
  ∀ x : ℕ → Polynomial ℝ, GyC51Target.StronglyQLogConcave x →
    ∀ n p j : ℕ, 1 ≤ j → j ≤ p → p ≤ n →
      GyC51Target.CoeffLogConcave (GyC51Target.E x n p j) ∧
      GyC51Target.CoeffLogConcave (GyC51Target.H x n p j)
