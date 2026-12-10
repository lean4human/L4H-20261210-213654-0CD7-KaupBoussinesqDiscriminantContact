import Mathlib

def wishpool_target_prop : Prop := (
  let Phase := ℝ × ℝ × ℝ × ℝ
  let linearFactor := fun (root : ℝ) => (Polynomial.X : Polynomial ℝ) - Polynomial.C root
  let sextic := fun (roots : Fin 6 → ℝ) =>
    linearFactor (roots 0) * linearFactor (roots 1) * linearFactor (roots 2) *
      linearFactor (roots 3) * linearFactor (roots 4) * linearFactor (roots 5)
  let jet := fun (c : Polynomial ℝ) (k : ℕ) (r : ℝ) =>
    Polynomial.eval r (Nat.rec c (fun _ d => Polynomial.derivative d) k)
  let wallRoot := fun (q : Phase) => -q.1 / 2
  let g1 := fun (c : Polynomial ℝ) (q : Phase) =>
    let y := q.2.1
    let r := wallRoot q
    jet c 1 r - y * jet c 3 r / 6 + y ^ 2 * jet c 5 r / 120
  let g2 := fun (c : Polynomial ℝ) (q : Phase) =>
    let y := q.2.1
    let r := wallRoot q
    jet c 0 r - y * jet c 2 r / 2 + y ^ 2 * jet c 4 r / 24 -
      y ^ 3 * jet c 6 r / 720 - r * g1 c q
  let levels := fun (c : Polynomial ℝ) (q : Phase) =>
    let w := q.1
    let y := q.2.1
    let a := q.2.2.1
    let b := q.2.2.2
    (a * b + g1 c q, (-(a ^ 2) - w * a * b + y * b ^ 2) / 2 - g2 c q)
  let discr := fun (q : Phase) => -4 * q.2.1
  let vectorField := fun (c : Polynomial ℝ) (q : Phase) =>
    let y := q.2.1
    let r := wallRoot q
    (q.2.2.2, q.2.2.1,
      jet c 2 r / 2 - y * jet c 4 r / 12 + y ^ 2 * jet c 6 r / 240,
      jet c 3 r / 6 - y * jet c 5 r / 60)
  let solves := fun (c : Polynomial ℝ) (q : ℝ → Phase) (I : Set ℝ) =>
    ∀ s ∈ I, HasDerivAt q (vectorField c (q s)) s
  let window := fun (T ε : ℝ) => Set.Ioo (T - ε) (T + ε)
  let leading := fun (q : ℝ → Phase) (T : ℝ) (order : ℕ) (coefficient : ℝ) =>
    coefficient ≠ 0 ∧
      Filter.Tendsto (fun s => discr (q s) / (s - T) ^ order)
        (nhdsWithin T {s : ℝ | s ≠ T}) (nhds coefficient)
  let classified := fun (c : Polynomial ℝ) (q : ℝ → Phase) (T : ℝ) =>
    let r := wallRoot (q T)
    let a := (q T).2.2.1
    let b := (q T).2.2.2
    (a ≠ 0 → leading q T 1 (-4 * a)) ∧
    (a = 0 → jet c 2 r ≠ 0 → leading q T 2 (-(jet c 2 r))) ∧
    (a = 0 → jet c 2 r = 0 → b ≠ 0 → leading q T 3 (b * jet c 3 r / 6)) ∧
    (a = 0 → jet c 2 r = 0 → b = 0 → leading q T 4 ((jet c 3 r) ^ 2 / 144))
  ∀ roots : Fin 6 → ℝ, StrictMono roots →
    let c := sextic roots
    (∀ (hit : Phase) (T : ℝ), discr hit = 0 →
      ∃ ε > 0, ∃ Q : ℝ → Phase,
        solves c Q (window T ε) ∧ Q T = hit) ∧
    (∀ (Q : ℝ → Phase) (T ε : ℝ), 0 < ε →
      solves c Q (window T ε) → discr (Q T) = 0 →
      classified c Q T ∧
      (∀ s ∈ window T ε, levels c (Q s) = levels c (Q T)) ∧
      (∀ (R : ℝ → Phase) (δ : ℝ), 0 < δ →
        solves c R (window T δ) → R T = Q T →
        ∃ ρ > 0, ρ ≤ ε ∧ ρ ≤ δ ∧ Set.EqOn Q R (window T ρ))) ∧
    (∀ (q : ℝ → Phase) (I : Set ℝ) (T wStar : ℝ),
      ((∃ A < T, I = Set.Ioo A T) ∨ I = Set.Iio T ∨
        (∃ B > T, I = Set.Ioo T B) ∨ I = Set.Ioi T) →
      solves c q I →
      (∀ s ∈ I, 0 ≤ discr (q s)) →
      Filter.Tendsto (fun s => ((q s).1, (q s).2.1))
        (nhdsWithin T I) (nhds (wStar, (0 : ℝ))) →
      ∃ ε > 0, ∃ Q : ℝ → Phase,
        solves c Q (window T ε) ∧ (Q T).1 = wStar ∧ discr (Q T) = 0 ∧
        Set.EqOn Q q (I ∩ window T ε) ∧
        (∀ s ∈ I, levels c (q s) = levels c (Q T)))
)
