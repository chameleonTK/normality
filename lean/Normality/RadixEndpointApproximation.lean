module

public import Normality.EndpointVisits

@[expose] public section

namespace Normality

/-- Distance to the full `B`-grid becomes distance to zero after multiplication by `B`.
The representatives `0 ≤ a < B` include the circle endpoint shared by `0` and `1`. -/
theorem dist_mul_grid_le_iff {B : ℕ} (hB : 0 < B) (x δ : ℝ) :
    dist ((((B : ℝ) * x) : ℝ) : UnitAddCircle) 0 ≤ (B : ℝ) * δ ↔
      ∃ a : ℕ, a < B ∧ dist (x : UnitAddCircle) (((a : ℝ) / (B : ℝ)) : UnitAddCircle) ≤ δ := by
  have hBR : 0 < (B : ℝ) := Nat.cast_pos.mpr hB
  have hnear (t ρ : ℝ) : ‖(t : UnitAddCircle)‖ ≤ ρ ↔ ∃ j : ℤ, |t - (j : ℝ)| ≤ ρ := by
    rw [AddCircle.norm_eq, inv_one, one_mul, mul_one]
    exact ⟨fun h => ⟨round t, h⟩, fun ⟨j, hj⟩ => (round_le t j).trans hj⟩
  have hscale (a : ℕ) (q : ℤ) :
      |(B : ℝ) * x - ((a : ℝ) + (B : ℝ) * (q : ℝ))| =
        (B : ℝ) * |x - (a : ℝ) / (B : ℝ) - (q : ℝ)| := by
    calc
      _ = |(B : ℝ) * (x - (a : ℝ) / (B : ℝ) - (q : ℝ))| := by
        congr 1
        field_simp
        ring
      _ = _ := by rw [abs_mul, abs_of_pos hBR]
  rw [dist_zero_right, hnear]
  constructor
  · rintro ⟨j, hj⟩
    let a := (j % (B : ℤ)).toNat
    have ha : (a : ℤ) = j % (B : ℤ) :=
      Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast hB.ne'))
    have haB : a < B := by
      have hlt : (a : ℤ) < (B : ℤ) := by
        rw [ha]
        exact Int.emod_lt_of_pos j (by exact_mod_cast hB)
      exact_mod_cast hlt
    refine ⟨a, haB, ?_⟩
    rw [dist_eq_norm, ← AddCircle.coe_sub, hnear]
    refine ⟨j / (B : ℤ), (mul_le_mul_iff_right₀ hBR).mp ?_⟩
    have heq : (a : ℤ) + (B : ℤ) * (j / (B : ℤ)) = j := by
      rw [ha, Int.emod_add_mul_ediv]
    have heqR : (a : ℝ) + (B : ℝ) * ((j / (B : ℤ) : ℤ) : ℝ) = (j : ℝ) := by
      exact_mod_cast heq
    rwa [← hscale, heqR]
  · rintro ⟨a, _, ha⟩
    rw [dist_eq_norm, ← AddCircle.coe_sub, hnear] at ha
    obtain ⟨q, hq⟩ := ha
    refine ⟨(a : ℤ) + (B : ℤ) * q, ?_⟩
    push_cast
    rw [hscale]
    exact mul_le_mul_of_nonneg_left hq hBR.le

/-- A visit near a radix endpoint is equivalent to a small rational
approximation with denominator `b^(n+k)` and numerator congruent to
`a` modulo `b^k`. The error for the original point is scaled by `b^n`. -/
theorem dist_pow_mul_radixEndpoint_le_iff {b : ℕ} (hb : 0 < b) (n k : ℕ)
    (x δ : ℝ) (a : ℤ) :
    dist ((((b : ℝ)^n * x) : ℝ) : UnitAddCircle)
        ((((a : ℝ) / (b : ℝ)^k) : ℝ) : UnitAddCircle) ≤ δ ↔
      ∃ j : ℤ, |x - (((a : ℝ) + (j : ℝ) * (b : ℝ)^k) / (b : ℝ)^(n+k))|
        ≤ δ / (b : ℝ)^n := by
  have hbR : 0 < (b : ℝ) := Nat.cast_pos.mpr hb
  have hn := pow_pos hbR n
  have hk := pow_pos hbR k
  let t := (b : ℝ)^n * x - (a : ℝ) / (b : ℝ)^k
  have herr (j : ℤ) :
      (b : ℝ)^n * |x - (((a : ℝ) + (j : ℝ) * (b : ℝ)^k) / (b : ℝ)^(n+k))| =
        |t - (j : ℝ)| := by
    have hs (z : ℝ) : (b : ℝ)^n * |z| = |(b : ℝ)^n * z| := by
      rw [abs_mul, abs_of_nonneg hn.le]
    rw [hs]
    congr 1
    dsimp [t]
    rw [pow_add]
    field_simp
    ring
  rw [dist_eq_norm, ← AddCircle.coe_sub, AddCircle.norm_eq, inv_one, one_mul, mul_one]
  change |t - (round t : ℤ)| ≤ δ ↔ _
  constructor
  · intro h
    refine ⟨round t, (le_div_iff₀ hn).2 ?_⟩
    rwa [mul_comm, herr]
  · rintro ⟨j, hj⟩
    have hj' := (le_div_iff₀ hn).1 hj
    rw [mul_comm, herr] at hj'
    exact (round_le t j).trans hj'

/-- The count of endpoint visits of the true radix orbit equals the count
of its constrained approximants, with one candidate start counted at most once. -/
theorem radixEndpointVisitCount_eq_approximationCount {b : ℕ} (hb : 0 < b)
    (starts : Finset ℕ) (k : ℕ) (x : ℝ) (δ : ℕ → ℝ) (a : ℤ) :
    endpointVisitCount starts (fun n => (((b : ℝ)^n * x : ℝ) : UnitAddCircle)) δ
        ((a : ℝ) / (b : ℝ)^k) (((a : ℝ)+1) / (b : ℝ)^k) =
      (by
        classical
        exact (starts.filter fun n =>
          ∃ j : ℤ, ∃ c ∈ ({a, a+1} : Set ℤ),
            |x - (((c : ℝ) + (j : ℝ) * (b : ℝ)^k) / (b : ℝ)^(n+k))|
              ≤ δ n / (b : ℝ)^n).card) := by
  classical
  unfold endpointVisitCount
  congr 1
  ext n
  rw [Finset.mem_filter, Finset.mem_filter, dist_pow_mul_radixEndpoint_le_iff hb]
  have hcast : ((a+1 : ℤ) : ℝ) = (a : ℝ)+1 := by push_cast; rfl
  rw [← hcast, dist_pow_mul_radixEndpoint_le_iff hb]
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨hn, (⟨j,hj⟩ | ⟨j,hj⟩)⟩
    · exact ⟨hn, j, a, Or.inl rfl, hj⟩
    · exact ⟨hn, j, a+1, Or.inr rfl, hj⟩
  · rintro ⟨hn, j, c, (rfl | rfl), hj⟩
    · exact ⟨hn, Or.inl ⟨j, hj⟩⟩
    · exact ⟨hn, Or.inr ⟨j, hj⟩⟩

end Normality
