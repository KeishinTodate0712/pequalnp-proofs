import PEqualNP.Defs

open PEqualNP.CircuitLowerBounds PEqualNP.MetaComplexity

private def wit : Circuit :=
  ⟨[⟨.or, [4, 1]⟩, ⟨.and, [6, 5]⟩, ⟨.and, [7, 5]⟩, ⟨.and, [8, 2]⟩, ⟨.or, [9, 0]⟩], 10⟩

set_option maxHeartbeats 0 in
private theorem wit_eval : ∀ x : Fin 6 → Bool,
    wit.eval (List.ofFn x) = (18085025547266206378 : ℕ).testBit (tableIndex x) := by
  decide +kernel

theorem PEqualNP.Outside.L_meta_142847 :
    PEqualNP.MetaComplexity.HasCircuitSize 6 (fun x : Fin 6 → Bool => (18085025547266206378 : ℕ).testBit (PEqualNP.MetaComplexity.tableIndex x)) 5 :=
  ⟨wit, by simp [FanInTwo, wit], by decide, wit_eval⟩
