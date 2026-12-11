import Mathlib

def wishpool_target_prop : Prop :=
  let Vertex := Bool × ℤ × ℤ
  let neighbors : Vertex → List Vertex := fun v =>
    let x := v.2.1
    let w := v.2.2
    if v.1 = true then
      [(false, x, w), (false, x + 1, w), (false, x, w + 1)]
    else
      [(true, x, w), (true, x - 1, w), (true, x, w - 1)]
  let inDiamond : ℕ → Vertex → Bool := fun q v =>
    let x := v.2.1
    let w := v.2.2
    decide (1 ≤ x ∧ -x ≤ w ∧ w ≤ x - 1 ∧
      x + (Int.natAbs w : ℤ) ≤ (q : ℤ) - 1 ∧ (v.1 = true ∨ w ≠ -x))
  let state : ℕ → ℕ → Vertex → ℕ := fun q t =>
    Nat.rec (motive := fun _ => Vertex → ℕ)
      (fun v =>
        if inDiamond q v = true ∧ v.1 = false ∧ v.2.1 = 1 ∧ v.2.2 = 0 then 1 else 0)
      (fun _ previous v =>
        if inDiamond q v = false then 0
        else if previous v ≠ 0 then 2
        else
          let proposals := ((neighbors v).filter (fun u => previous u == 1)).length
          if proposals = 0 then 0 else if proposals = 1 then 1 else 2)
      t
  ∀ k : ℕ,
    let q : ℕ := 2 ^ (k + 1)
    (∃ v : Vertex, state q (2 * q - 3) v = 1) ∧
      (∀ (t : ℕ) (v : Vertex), 2 * q - 3 < t → state q t v ≠ 1)
