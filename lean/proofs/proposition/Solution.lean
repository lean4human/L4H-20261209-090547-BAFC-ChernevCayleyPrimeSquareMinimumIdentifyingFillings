-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.FiniteGroups.CayleyTables.ChernevCayleyPrimeSquares

private theorem identifyingSizes_eq (n : ℕ) :
    ChernevPrimeSquares.identifyingSizes n =
      {m | ∃ P : ChernevCayley.Filling n, ChernevCayley.Identifies P ∧ P.cells.card = m} := by
  apply Set.ext
  intro m
  change
    (∃ cells : Finset (ChernevPrimeSquares.Cell n),
      ChernevPrimeSquares.IsFunctional cells ∧ ChernevPrimeSquares.Identifies cells ∧
        cells.card = m) ↔
    (∃ P : ChernevCayley.Filling n, ChernevCayley.Identifies P ∧ P.cells.card = m)
  constructor
  · rintro ⟨cells, hFunctional, hIdentifies, hCard⟩
    let P : ChernevCayley.Filling n := ⟨cells, fun {i j x y} hx hy => hFunctional i j x y hx hy⟩
    exact ⟨P, hIdentifies, hCard⟩
  · rintro ⟨P, hIdentifies, hCard⟩
    exact ⟨P.cells, fun _ _ _ _ hx hy => P.functional hx hy, hIdentifies, hCard⟩

private theorem minimum_of_upstream {n k : ℕ} (h : ChernevCayley.a n = k + 1) :
    IsLeast (ChernevPrimeSquares.identifyingSizes n) (k + 1) := by
  let sizes : Set ℕ :=
    {m | ∃ P : ChernevCayley.Filling n, ChernevCayley.Identifies P ∧ P.cells.card = m}
  have hSizes : ChernevPrimeSquares.identifyingSizes n = sizes := identifyingSizes_eq n
  have hInf : sInf sizes = k + 1 := h
  rw [hSizes, ← hInf]
  refine ⟨Nat.sInf_mem (Nat.nonempty_of_sInf_eq_succ hInf), ?_⟩
  intro m hm
  exact Nat.sInf_le hm

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨?_, ?_, ?_⟩
  · exact minimum_of_upstream (k := 2) ChernevCayley.a_order49
  · exact minimum_of_upstream (k := 3) ChernevCayley.a_order121
  · exact minimum_of_upstream (k := 4) ChernevCayley.a_order289
