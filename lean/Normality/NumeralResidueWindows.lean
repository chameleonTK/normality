module

public import Normality.ConcatenationGrowth

@[expose] public section

namespace Normality

/-- Integer value of a word in most-significant-first reading order. -/
def numeralWindowValue {b k : ℕ} (w : Fin k → Fin b) : ℕ :=
  Nat.ofDigits b (List.ofFn (fun i => (w i.rev).val))

theorem numeralWindowValue_lt {b k : ℕ} (hb : 2 ≤ b) (w : Fin k → Fin b) :
    numeralWindowValue w < b ^ k := by
  apply Nat.mapsTo_ofDigits (by omega : 1 < b) k
  refine ⟨List.length_ofFn, ?_⟩
  intro d hd
  obtain ⟨i, rfl⟩ := List.mem_ofFn.1 hd
  exact (w i.rev).isLt

/-- A length-`k` word occurs inside a numeral precisely when the
appropriate shifted residue equals the integer value of the word. -/
theorem numeralWindow_iff_shiftedResidue {b k : ℕ} (hb : 2 ≤ b)
    (a n : ℕ) (w : Fin k → Fin b) (hn : n + k ≤ (b.digits a).length) :
    (∀ i : Fin k, ∃ hi : n+i.val < (b.digits a).length,
        numeralWord b hb a ⟨n+i.val, hi⟩ = w i) ↔
      (a / b^((b.digits a).length - (n+k))) % b^k = numeralWindowValue w := by
  let s := (b.digits a).length - (n+k)
  let u := ((b.digits a).drop s).take k
  let v := List.ofFn (fun i : Fin k => (w i.rev).val)
  have hlen : u.length = k := by simp [u, s, List.length_take, List.length_drop]; omega
  have hu : ∀ x ∈ u, x < b := by
    intro x hx
    exact Nat.digits_lt_base (by omega) (List.mem_of_mem_drop (List.mem_of_mem_take hx))
  have hv : ∀ x ∈ v, x < b := by
    intro x hx
    obtain ⟨i, rfl⟩ := List.mem_ofFn.1 hx
    exact (w i.rev).isLt
  have hval : (a / b^s) % b^k = Nat.ofDigits b u := by
    rw [Nat.self_div_pow_eq_ofDigits_drop _ _ hb]
    exact Nat.ofDigits_mod_pow_eq_ofDigits_take k (by omega) _
      (fun _ h => Nat.digits_lt_base (by omega) (List.mem_of_mem_drop h))
  change _ ↔ (a / b^s) % b^k = Nat.ofDigits b v
  rw [hval]
  have hvlen : v.length = k := List.length_ofFn
  have hInject : Nat.ofDigits b u = Nat.ofDigits b v ↔ u = v :=
    ⟨Nat.ofDigits_inj_of_len_eq (by omega) (hlen.trans hvlen.symm) hu hv, congrArg _⟩
  rw [hInject]
  have hget (i : Fin k) :
      u[i.val]'(by rw [hlen]; exact i.isLt) =
        (numeralWord b hb a ⟨n+i.rev.val, by have := i.rev.isLt; omega⟩).val := by
    change (((b.digits a).drop s).take k)[i.val] = _
    rw [List.getElem_take, List.getElem_drop]
    have hi : n+i.rev.val < (b.digits a).reverse.length := by
      rw [List.length_reverse]
      have := i.rev.isLt
      omega
    change (b.digits a)[s+i.val]'_ = (b.digits a).reverse[n+i.rev.val]'hi
    rw [List.getElem_reverse]
    congr 1
    have := i.isLt
    simp only [Fin.val_rev]
    dsimp [s]
    omega
  constructor
  · intro h
    apply List.ext_getElem (hlen.trans hvlen.symm)
    intro i hi hj
    have hi' : i < k := hlen ▸ hi
    let j : Fin k := ⟨i, hi'⟩
    obtain ⟨_, he⟩ := h j.rev
    change u[j.val]'hi = v[j.val]'hj
    rw [hget, he]
    simp [v]
  · intro h i
    have hi : n+i.val < (b.digits a).length := by have := i.isLt; omega
    refine ⟨hi, Fin.ext ?_⟩
    have he := hget i.rev
    have ht : u[i.rev.val]'(by rw [hlen]; exact i.rev.isLt) = (w i).val := by
      have hElem := getElem_congr h (i := i.rev.val) rfl
        (by rw [hlen]; exact i.rev.isLt)
      refine hElem.trans ?_
      simp only [v, List.getElem_ofFn]
      change (w i.rev.rev).val = (w i).val
      rw [Fin.rev_rev]
    have hidx : (⟨n+i.rev.rev.val, by have := i.rev.rev.isLt; omega⟩ :
        Fin (b.digits a).length) = ⟨n+i.val, hi⟩ := Fin.ext (by simp)
    exact (congrArg (fun j => (numeralWord b hb a j).val) hidx).symm.trans (he.symm.trans ht)

/-- The shifted residue test is membership in one interval modulo the
power of the base determined by the right endpoint of the window. -/
theorem shiftedResidue_iff_mod_mem_Ico {b k : ℕ} (hb : 2 ≤ b)
    (a s : ℕ) (w : Fin k → Fin b) :
    (a / b^s) % b^k = numeralWindowValue w ↔
      a % b^(s+k) ∈ Finset.Ico (numeralWindowValue w * b^s)
        ((numeralWindowValue w + 1) * b^s) := by
  have hp : 0 < b^s := pow_pos (by omega) _
  rw [pow_add, ← Nat.mod_mul_right_div_self, Finset.mem_Ico,
    ← Nat.le_div_iff_mul_le hp, ← Nat.div_lt_iff_lt_mul hp]
  omega

/-- Count internal occurrences by summing the residue-interval tests,
indexed by the number of digits to the right of the window. -/
theorem finiteWordOccurrenceCount_numeral_eq_sum_residue {b k : ℕ} (hb : 2 ≤ b)
    (a : ℕ) (w : Fin k → Fin b) :
    finiteWordOccurrenceCount (numeralWord b hb a) w =
      ∑ s ∈ Finset.range ((b.digits a).length + 1 - k),
        if a % b^(s+k) ∈ Finset.Ico (numeralWindowValue w * b^s)
          ((numeralWindowValue w + 1) * b^s) then 1 else 0 := by
  classical
  let ell := (b.digits a).length
  let f (s : ℕ) : ℕ := if a % b^(s+k) ∈
    Finset.Ico (numeralWindowValue w * b^s) ((numeralWindowValue w + 1) * b^s)
    then 1 else 0
  unfold finiteWordOccurrenceCount
  rw [Finset.card_filter]
  change _ = ∑ s ∈ Finset.range (ell + 1 - k), f s
  calc
    _ = ∑ n ∈ Finset.range (ell + 1 - k), f (ell + 1 - k - 1 - n) := by
      apply Finset.sum_congr rfl
      intro n hn
      have hn' := Finset.mem_range.mp hn
      have he : ell + 1 - k - 1 - n = ell - (n + k) := by omega
      rw [he]
      have hwin := (numeralWindow_iff_shiftedResidue hb a n w (by omega)).trans
        (shiftedResidue_iff_mod_mem_Ico hb a (ell - (n + k)) w)
      unfold f
      split_ifs with h1 h2 h2
      · rfl
      · exact (h2 (hwin.mp h1)).elim
      · exact (h1 (hwin.mpr h2)).elim
      · rfl
    _ = _ := Finset.sum_range_reflect f _

end Normality
