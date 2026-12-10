import Mathlib

open Matrix MatrixOrder ComplexOrder

/-- Tensor the matrix map with the identity on an n-dimensional ancillary system. -/
noncomputable def FanWuFei.amplification {a b : Type}
    [Fintype a] [DecidableEq a] [Fintype b] [DecidableEq b]
    (φ : Matrix a a ℂ →ₗ[ℂ] Matrix b b ℂ) (n : ℕ) :
    Matrix (a × Fin n) (a × Fin n) ℂ →ₗ[ℂ] Matrix (b × Fin n) (b × Fin n) ℂ :=
  let ancillaBasis := Matrix.stdBasis ℂ (Fin n) (Fin n)
  let tensorMatrix :=
    LinearMap.toMatrix
      (Module.Basis.tensorProduct (Matrix.stdBasis ℂ a a) ancillaBasis)
      (Module.Basis.tensorProduct (Matrix.stdBasis ℂ b b) ancillaBasis)
      (TensorProduct.map φ (LinearMap.id : Matrix (Fin n) (Fin n) ℂ →ₗ[ℂ] Matrix (Fin n) (Fin n) ℂ))
  Matrix.toLin (Matrix.stdBasis ℂ (a × Fin n) (a × Fin n))
    (Matrix.stdBasis ℂ (b × Fin n) (b × Fin n))
    (Matrix.reindex (Equiv.prodProdProdComm b b (Fin n) (Fin n))
      (Equiv.prodProdProdComm a a (Fin n) (Fin n)) tensorMatrix)

def FanWuFei.completelyPositive {a b : Type}
    [Fintype a] [DecidableEq a] [Fintype b] [DecidableEq b]
    (φ : Matrix a a ℂ →ₗ[ℂ] Matrix b b ℂ) : Prop :=
  ∀ (n : ℕ) ⦃x : Matrix (a × Fin n) (a × Fin n) ℂ⦄,
    x.PosSemidef → (FanWuFei.amplification φ n x).PosSemidef

/-- Equations (1) and (2) at z = 1, with spectral powers via functional calculus. -/
noncomputable def FanWuFei.renyiDiv {c : Type} [Fintype c] [DecidableEq c]
    (α : ℝ) (ρ σ : Matrix c c ℂ) : ℝ :=
  ((RCLike.re (cfc (fun x : ℝ => x ^ ((1 - α) / 2)) σ *
    cfc (fun x : ℝ => x ^ α) ρ * cfc (fun x : ℝ => x ^ ((1 - α) / 2)) σ).trace) ^
    (1 / α) - 1) / (α - 1)

/-- Coherence of the normalized Choi state, using the state formulation of Eq. (7). -/
noncomputable def FanWuFei.coherence {a b : Type}
    [Fintype a] [DecidableEq a] [Fintype b] [DecidableEq b]
    (α : ℝ) (φ : Matrix a a ℂ →ₗ[ℂ] Matrix b b ℂ) : ℝ :=
  sInf {r | ∃ σ : Matrix (a × b) (a × b) ℂ,
    (σ.PosSemidef ∧ σ.trace = 1) ∧ diagonal (fun i => σ i i) = σ ∧
    r = FanWuFei.renyiDiv α
      (fun p q => (Fintype.card a : ℂ)⁻¹ * φ (single p.1 q.1 1) p.2 q.2) σ}

/-- Eq. (10) at z = 1 with the dephasing maps of Eq. (9). -/
noncomputable def FanWuFei.commutativityCoherence {a b : Type}
    [Fintype a] [DecidableEq a] [Fintype b] [DecidableEq b]
    (α : ℝ) (φ : Matrix a a ℂ →ₗ[ℂ] Matrix b b ℂ) : ℝ :=
  sSup {r | ∃ ρ : Matrix a a ℂ, (ρ.PosSemidef ∧ ρ.trace = 1) ∧
    r = FanWuFei.renyiDiv α
      (φ (diagonal (fun i => ρ i i))) (diagonal (fun i => φ ρ i i))}

/-- Fan, Wu and Fei, arXiv:2506.10796v1, p. 8, with the order range on p. 4. -/
def wishpool_target_prop : Prop :=
  ∀ (a b : Type) [Fintype a] [DecidableEq a] [Fintype b] [DecidableEq b]
    (φ : Matrix a a ℂ →ₗ[ℂ] Matrix b b ℂ),
    FanWuFei.completelyPositive φ → (∀ x, (φ x).trace = x.trace) →
      ∀ α : ℝ, (0 < α ∧ α < 1) ∨ (1 < α ∧ α ≤ 2) →
        FanWuFei.commutativityCoherence α φ ≤ FanWuFei.coherence α φ
