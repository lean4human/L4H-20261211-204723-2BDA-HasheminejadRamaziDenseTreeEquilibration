import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (n : ℕ) (graph : SimpleGraph (Fin n)),
      let neighbors : Fin n → Finset (Fin n) :=
        fun i => Finset.univ.filter (graph.Adj i)
      let dense : Prop :=
        ∃ i j : Fin n,
          i ≠ j ∧ 2 < (neighbors i).card ∧ 2 < (neighbors j).card ∧
            (graph.Adj i j ∨ ∃ k, graph.Adj i k ∧ graph.Adj k j)
      graph.IsTree →
      dense →
      ∀ (imitator : Fin n → Bool) (pay : Fin n → Bool → Bool → ℝ),
        (∀ i, max (pay i true false) (pay i false true) <
          min (pay i false false) (pay i true true)) →
        let utility : (Fin n → Bool) → Fin n → ℝ :=
          fun x i => (neighbors i).sum (fun j => pay i (x i) (x j))
        let hasMaximizer : (Fin n → Bool) → Fin n → Bool → Prop :=
          fun x i s => ∃ j, graph.Adj i j ∧ x j = s ∧
            ∀ k, graph.Adj i k → utility x k ≤ utility x j
        let update : (Fin n → Bool) → Fin n → Bool :=
          fun x i =>
            if imitator i then
              if hasMaximizer x i false then
                if hasMaximizer x i true then x i else false
              else if hasMaximizer x i true then true else x i
            else
              if utility (Function.update x i false) i <
                  utility (Function.update x i true) i then true
              else if utility (Function.update x i true) i <
                  utility (Function.update x i false) i then false
              else x i
        let trajectory : (Fin n → Bool) → (ℕ → Fin n) → ℕ → (Fin n → Bool) :=
          fun x a t => Nat.rec (motive := fun _ => Fin n → Bool) x
            (fun s state => Function.update state (a s) (update state (a s))) t
        let equilibrium : (Fin n → Bool) → Prop :=
          fun x => ∀ (a : ℕ → Fin n) (t : ℕ), trajectory x a t = x
        ∀ (x : Fin n → Bool) (a : ℕ → Fin n),
          (∀ i s, ∃ u ≥ s, a u = i) →
          ∃ t, equilibrium (trajectory x a t)
