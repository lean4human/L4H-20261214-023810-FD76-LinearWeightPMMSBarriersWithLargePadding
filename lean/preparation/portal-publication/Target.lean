import Mathlib

def wishpool_target_prop : Prop :=
  ∀ B : ℕ, 0 < B →
    ∃ (C M₀ T : ℕ) (q : ℚ),
      0 < C ∧ 0 < M₀ ∧ 0 < T ∧ 0 < q ∧ q < 1 ∧
      ∀ n m r : ℕ,
        3 ≤ n → m = n + 6 + r → m ≤ B * n → M₀ ≤ m →
        T ^ 2 * m ≤ r ^ 2 →
        ∃ weights : Matrix (Fin n) (Fin m) ℕ,
          (∀ i g, 0 < weights i g ∧ weights i g ≤ C * m) ∧
          (∀ i, Function.Injective (weights i)) ∧
          (∀ i j : Fin n, i ≠ j →
            ∃ g h : Fin m, weights i g < weights i h ∧ weights j h < weights j g) ∧
          (let realWeights : Matrix (Fin n) (Fin m) ℝ := fun i g => (weights i g : ℝ)
           realWeights.rank = n) ∧
          (∀ owner : Fin m → Fin n,
            let bundle (i : Fin n) : Finset (Fin m) :=
              Finset.univ.filter (fun g => owner g = i)
            let value (i : Fin n) (goods : Finset (Fin m)) : ℕ :=
              goods.sum (weights i)
            ∃ i j : Fin n, i ≠ j ∧
              (let pool := bundle i ∪ bundle j
               let benchmark :=
                 pool.powerset.sup (fun side => min (value i side) (value i (pool \ side)))
               0 < benchmark ∧
                 (value i (bundle i) : ℚ) ≤ q * (benchmark : ℚ)))
