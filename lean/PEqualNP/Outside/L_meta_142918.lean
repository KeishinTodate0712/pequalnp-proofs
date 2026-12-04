import PEqualNP.Defs

open PEqualNP.CircuitLowerBounds PEqualNP.MetaComplexity

private def wit : Circuit :=
  ⟨[⟨.and, [3, 0]⟩, ⟨.and, [4, 5]⟩, ⟨.or, [6, 7]⟩, ⟨.and, [8, 3]⟩], 9⟩

set_option maxHeartbeats 0 in
private theorem wit_eval : ∀ x : Fin 6 → Bool,
    wit.eval (List.ofFn x) = (18374873399500515840 : ℕ).testBit (tableIndex x) := by
  decide +kernel

theorem PEqualNP.Outside.L_meta_142918 :
    PEqualNP.MetaComplexity.HasCircuitSize 6 (fun x : Fin 6 → Bool => (18374873399500515840 : ℕ).testBit (PEqualNP.MetaComplexity.tableIndex x)) 4 :=
  ⟨wit, by simp [FanInTwo, wit], by decide, wit_eval⟩
