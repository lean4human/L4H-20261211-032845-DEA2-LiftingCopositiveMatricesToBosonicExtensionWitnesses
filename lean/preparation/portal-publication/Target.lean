import Mathlib

open scoped BigOperators ComplexOrder

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ n r : ℕ, 1 ≤ n → 2 ≤ r →
      let LocalIndex := Fin n
      let Site := Fin (r + 1)
      let TensorIndex := Site → LocalIndex
      let PairIndex := LocalIndex × LocalIndex
      let RealMatrix := Matrix LocalIndex LocalIndex ℝ
      let PairOperator := Matrix PairIndex PairIndex ℂ
      let Extension := Matrix TensorIndex TensorIndex ℂ
      let root : Site := ⟨0, Nat.zero_lt_succ r⟩
      let inParriloLevel : RealMatrix → Prop := fun M =>
        (∀ i j, M i j = M j i) ∧
        let x : LocalIndex → MvPolynomial LocalIndex ℝ := MvPolynomial.X
        let polynomial :=
          (∑ i : LocalIndex, x i ^ 2) ^ (r - 1) *
            (∑ i : LocalIndex, ∑ j : LocalIndex,
              (MvPolynomial.C (M i j) : MvPolynomial LocalIndex ℝ) * x i ^ 2 * x j ^ 2)
        ∃ count : ℕ, ∃ q : Fin count → MvPolynomial LocalIndex ℝ,
          polynomial = ∑ t : Fin count, q t ^ 2
      let fill : (a : Site) → PairIndex →
          ({s : Site // s ≠ root ∧ s ≠ a} → LocalIndex) → TensorIndex :=
        fun a x z s =>
          if atRoot : s = root then x.1
          else if atLeaf : s = a then x.2
          else z ⟨s, atRoot, atLeaf⟩
      let edgeMarginal : Site → Extension → PairOperator :=
        fun a E x y =>
          ∑ z : ({s : Site // s ≠ root ∧ s ≠ a} → LocalIndex),
            E (fill a x z) (fill a y z)
      let boseOnLeaves : Extension → Prop := fun E =>
        ∀ (σ : Equiv.Perm Site), σ root = root →
          ∀ x y : TensorIndex, E (fun s => x (σ s)) y = E x y
      let fullyPPT : Extension → Prop := fun E =>
        ∀ S : Finset Site, S.Nonempty → S ≠ Finset.univ →
          Matrix.PosSemidef (fun x y : TensorIndex =>
            E (fun s => if s ∈ S then y s else x s)
              (fun s => if s ∈ S then x s else y s))
      let inWitnessCone : PairOperator → Prop := fun W =>
        ∀ (ρ : PairOperator) (E : Extension),
          Matrix.PosSemidef ρ → Matrix.PosSemidef E → boseOnLeaves E → fullyPPT E →
          (∀ a : Site, a ≠ root → edgeMarginal a E = ρ) →
          0 ≤ Complex.re (∑ x : PairIndex, ∑ y : PairIndex, W x y * ρ y x)
      let liftLDUI : RealMatrix → RealMatrix → PairOperator := fun M N x y =>
        if x = y then (N x.1 x.2 : ℂ)
        else if x.1 = y.2 ∧ x.2 = y.1 then ((M x.1 x.2 - N x.1 x.2 : ℝ) : ℂ)
        else 0
      let transposeSecond : PairOperator → PairOperator :=
        fun W x y => W (x.1, y.2) (y.1, x.2)
      let isLift : RealMatrix → RealMatrix → Prop := fun M N =>
        (∀ i j, N i j = N j i) ∧
        (∀ i j, 0 ≤ N i j) ∧
        (∀ i, N i i = M i i) ∧
        inWitnessCone (liftLDUI M N) ∧
        inWitnessCone (transposeSecond (liftLDUI M N))
      ∀ M : RealMatrix, inParriloLevel M →
        (∃ N : RealMatrix, isLift M N) ∧
        (∃ maximum : ℝ,
          (∀ i j, M i j ≤ maximum) ∧
          (∃ i j, M i j = maximum) ∧
          ∃ N : RealMatrix, isLift M N ∧ (∀ i j, i ≠ j → N i j = maximum))
