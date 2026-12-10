import Mathlib

open scoped LinearAlgebra.Projectivization

abbrev BartoliBorelloMarino44.Ambient (E : Type) := (E × E) × (E × E)

/-- The projective points represented by the nonzero vectors of a base-field subspace. -/
def BartoliBorelloMarino44.projectivePoints
    {F E : Type} [Field F] [Field E] [Algebra F E]
    (U : Submodule F (BartoliBorelloMarino44.Ambient E)) :
    Set (ℙ E (BartoliBorelloMarino44.Ambient E)) :=
  {p | ∃ v ∈ U, ∃ hv : v ≠ 0, Projectivization.mk E v hv = p}

/-- The subspace from Theorem 2.1 and Remark 2.2 with one Frobenius block. -/
noncomputable def BartoliBorelloMarino44.moore
    (F E : Type) [Field F] [Fintype F] [Field E] [Algebra F E] (s : Fin 4) :
    Submodule F (BartoliBorelloMarino44.Ambient E) :=
  let f := (FiniteField.frobeniusAlgHom F E ^ (s.val + 1)).toLinearMap
  LinearMap.range ((LinearMap.id.prod f).prodMap
    ((Algebra.linearMap F E).prodMap (Algebra.linearMap F E)))

def BartoliBorelloMarino44.coversTwo
    {F E : Type} [Field F] [Field E] [Algebra F E]
    (U : Submodule F (BartoliBorelloMarino44.Ambient E)) : Prop :=
  ∀ z : BartoliBorelloMarino44.Ambient E, ∃ u ∈ U, ∃ v ∈ U, ∃ a b : E, a • u + b • v = z

def BartoliBorelloMarino44.coversOne
    {F E : Type} [Field F] [Field E] [Algebra F E]
    (U : Submodule F (BartoliBorelloMarino44.Ambient E)) : Prop :=
  ∀ z : BartoliBorelloMarino44.Ambient E, ∃ u ∈ U, ∃ a : E, a • u = z

open BartoliBorelloMarino44 in
/-- Question 4.4 for every odd base order with ρ = t = 2 and m = 5. -/
def wishpool_target_prop : Prop :=
  ∀ (F E : Type) [Field F] [Fintype F] [Field E] [Finite E] [Algebra F E],
    Module.finrank F E = 5 → Odd (Fintype.card F) →
      ∃ U : Submodule F (Ambient E),
        Module.finrank F U = 7 ∧ coversTwo U ∧ ¬ coversOne U ∧
        (∀ V : Submodule F (Ambient E), coversTwo V → Module.finrank F U ≤ Module.finrank F V) ∧
        ∀ (s : Fin 4) (σ : E ≃+* E),
          letI : RingHomInvPair (σ : E →+* E) (σ.symm : E →+* E) :=
            RingHomInvPair.of_ringEquiv σ
          letI : RingHomInvPair (σ.symm : E →+* E) (σ : E →+* E) :=
            RingHomInvPair.of_ringEquiv σ.symm
          ∀ T : Ambient E ≃ₛₗ[(σ : E →+* E)] Ambient E,
            Projectivization.map T.toLinearMap T.injective '' projectivePoints U ≠
              projectivePoints (moore F E s)
