import PEqualNP.Defs

open PEqualNP.CircuitLowerBounds PEqualNP.MetaComplexity

private def wit : Circuit :=
  ⟨[⟨.not, [3]⟩, ⟨.or, [0, 6]⟩, ⟨.and, [7, 1]⟩, ⟨.and, [8, 1]⟩, ⟨.or, [9, 2]⟩], 10⟩

set_option maxHeartbeats 0 in
private theorem wit_eval : ∀ x : Fin 6 → Bool,
    wit.eval (List.ofFn x) = (17941488780929988860 : ℕ).testBit (tableIndex x) := by
  decide +kernel

theorem PEqualNP.Outside.L_meta_144174 :
    PEqualNP.MetaComplexity.HasCircuitSize 6 (fun x : Fin 6 → Bool => (17941488780929988860 : ℕ).testBit (PEqualNP.MetaComplexity.tableIndex x)) 5 :=
  ⟨wit, by simp [FanInTwo, wit], by decide, wit_eval⟩
