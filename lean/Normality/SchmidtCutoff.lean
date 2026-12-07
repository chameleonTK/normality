module

public import Normality.SchmidtNormalization
public import Normality.SchmidtDigitAverages

@[expose] public section

namespace Normality

open Finset

/-- A pair of adjacent digits, indexed by its least significant position,
is good if it is neither all zero nor all maximal. -/
def schmidtGoodPair (b n k : ℕ) : Prop :=
  1 ≤ (n/b^k)%b^2 ∧ (n/b^k)%b^2 < b^2-1

instance (b n k : ℕ) : Decidable (schmidtGoodPair b n k) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Multiplication by a whole radix power translates pair positions. -/
theorem schmidtGoodPair_shift {b n t k : ℕ} (hb : 2 ≤ b) :
    schmidtGoodPair b (n*b^t) (t+k) ↔ schmidtGoodPair b n k := by
  unfold schmidtGoodPair
  rw [pow_add, ← Nat.div_div_eq_div_mul, Nat.mul_div_cancel _ (pow_pos (by omega) t)]

private theorem div_pred_eq_of_not_dvd {n d : ℕ} (h : ¬d ∣ n) (hd : 0 < d) :
    (n-1)/d = n/d := by
  have hrem : 0 < n%d := Nat.pos_of_ne_zero (mt Nat.dvd_of_mod_eq_zero h)
  have hdecomp := Nat.mod_add_div' n d
  have he : n-1 = (n%d-1) + (n/d)*d := by omega
  rw [he, Nat.add_mul_div_right _ _ hd, Nat.div_eq_of_lt (by have := Nat.mod_lt n hd; omega),
    zero_add]

private theorem not_schmidtGoodPair_of_dvd {b n k : ℕ} (hb : 2 ≤ b)
    (h : b^(k+2) ∣ n) : ¬schmidtGoodPair b n k := by
  rw [pow_add] at h
  obtain ⟨a, rfl⟩ := h
  rw [show b^k*b^2*a = b^2*a*b^k by ac_rfl]
  simp [schmidtGoodPair, Nat.mul_div_cancel _ (pow_pos (by omega : 0 < b) k)]

private theorem card_le_card_erase_add_one {G : Finset ℕ} (k : ℕ) :
    G.card ≤ (G.erase k).card+1 := by
  by_cases hk : k ∈ G
  · exact (card_erase_add_one hk).symm.le
  · simp [erase_eq_of_notMem hk]

/-- A borrow from a positive numeral can destroy at most two good pairs.
The potential losses are the pairs incident with its first nonzero digit. -/
theorem schmidt_good_pairs_card_le_pred_add_two {b n : ℕ} (hb : 2 ≤ b) (hn : 0 < n)
    (S : Finset ℕ) :
    (S.filter (schmidtGoodPair b n)).card ≤ (S.filter (schmidtGoodPair b (n-1))).card+2 := by
  let t := padicValNat b n
  have hbd : b^t ∣ n := pow_padicValNat_dvd
  have hbn : ¬b^(t+1) ∣ n := by
    rw [padicValNat_dvd_iff_le_of_ne_one (by omega : b ≠ 1) hn.ne']
    change ¬ t+1 ≤ t
    omega
  let G := S.filter (schmidtGoodPair b n)
  have hl := card_le_card_erase_add_one (G := G) t
  have hl' := card_le_card_erase_add_one (G := G.erase t) (t-1)
  have hsub : (G.erase t).erase (t-1) ⊆ S.filter (schmidtGoodPair b (n-1)) := by
    intro k hk
    have hk₁ := mem_erase.mp hk
    have hk₂ := mem_erase.mp hk₁.2
    have hk₃ := mem_filter.mp hk₂.2
    have hkt : t < k := by
      by_contra! h
      have hle : k+2 ≤ t := by omega
      exact not_schmidtGoodPair_of_dvd hb ((pow_dvd_pow b hle).trans hbd) hk₃.2
    have hnd : ¬b^k ∣ n := fun h => hbn ((pow_dvd_pow b (by omega)).trans h)
    refine mem_filter.mpr ⟨hk₃.1, ?_⟩
    unfold schmidtGoodPair at *
    rw [div_pred_eq_of_not_dvd hnd (pow_pos (by omega) k)]
    exact hk₃.2
  have hc := card_le_card hsub
  change G.card ≤ _
  omega

/-- A quotient reads exactly the pairs whose positions are translated
upward by the quotient's radix exponent in the original numeral. -/
theorem schmidtGoodPair_quotient {b n t k : ℕ} :
    schmidtGoodPair b (n/b^t) k ↔ schmidtGoodPair b n (t+k) := by
  simp only [schmidtGoodPair, Nat.div_div_eq_div_mul, pow_add]


/-- If fewer good pairs occur than there are complete disjoint blocks of
pair positions, one of those blocks contains no good pair. -/
theorem schmidt_exists_bad_pair_block {b n K m h : ℕ}
    (hc : ((Ico K (K+m*h)).filter (schmidtGoodPair b n)).card < m) :
    ∃ i < m, ∀ j < h, ¬schmidtGoodPair b n (K+i*h+j) := by
  classical
  by_contra! hn
  choose f hlt hf using hn
  let g : ℕ → ℕ := fun i => if hi : i < m then K+i*h+f i hi else 0
  have hcard : (range m).card ≤ ((Ico K (K+m*h)).filter (schmidtGoodPair b n)).card := by
    apply card_le_card_of_injOn g
    · intro i hi
      have hi' := mem_range.mp (mem_coe.mp hi)
      apply mem_coe.mpr
      simp only [g, dite_eq_left hi']
      apply mem_filter.mpr
      refine ⟨mem_Ico.mpr ⟨by omega, ?_⟩, hf i hi'⟩
      have hh := Nat.mul_le_mul_right h (show i+1 ≤ m by omega)
      rw [Nat.add_mul, Nat.one_mul] at hh
      have := hlt i hi'
      omega
    · intro i hi j hj hij
      have hi' := mem_range.mp (mem_coe.mp hi)
      have hj' := mem_range.mp (mem_coe.mp hj)
      simp only [g, dite_eq_left hi', dite_eq_left hj'] at hij
      have horder {i j : ℕ} (hi : i < m) (hj : j < m) (hij' : i < j) :
          K+i*h+f i hi < K+j*h+f j hj := by
        have hm' := Nat.mul_le_mul_right h (show i+1 ≤ j by omega)
        rw [Nat.add_mul, Nat.one_mul] at hm'
        have := hlt i hi
        omega
      exact ((lt_trichotomy i j).resolve_left (fun hj => (horder hi' hj' hj).ne hij))
        |>.resolve_right (fun hi => (horder hj' hi' hi).ne hij.symm)
  simp only [card_range] at hcard
  omega

private theorem max_digits_div {p b : ℕ} (hp : 0 < p) (hb : 0 < b) :
    (p*b-1)/p = b-1 := by
  have he : p*b = (b-1)*p+p := by
    calc
      _ = p*((b-1)+1) := by congr 1; omega
      _ = _ := by rw [Nat.mul_add, Nat.mul_one, Nat.mul_comm p]
  apply Nat.div_eq_of_lt_le
  · rw [he]; omega
  · have hsum : (b-1+1)*p = p*b := by rw [show b-1+1 = b by omega, Nat.mul_comm]
    rw [hsum]
    have := Nat.mul_pos hp hb
    omega

private theorem max_digits_mod {p b : ℕ} (hp : 0 < p) (hb : 0 < b) :
    (p*b-1)%p = p-1 := by
  have he := Nat.mod_add_div' (p*b-1) p
  rw [max_digits_div hp hb] at he
  have he' : p*b = (b-1)*p+p := by
    calc
      _ = p*((b-1)+1) := by congr 1; omega
      _ = _ := by rw [Nat.mul_add, Nat.mul_one, Nat.mul_comm p]
  omega

private theorem schmidt_bad_pair_digits {b n : ℕ} (hb : 2 ≤ b)
    (h : ¬schmidtGoodPair b n 0) :
    (n%b = 0 ∧ n/b%b = 0) ∨ (n%b = b-1 ∧ n/b%b = b-1) := by
  unfold schmidtGoodPair at h
  simp only [pow_zero, Nat.div_one] at h
  rw [pow_two] at h
  have hb' : 0 < b := by omega
  have hlt := Nat.mod_lt n (Nat.mul_pos hb' hb')
  have hcases : n%(b*b) = 0 ∨ n%(b*b) = b*b-1 := by omega
  rw [← Nat.mod_mul_right_div_self n b b]
  rcases hcases with hzero | hmax
  · exact Or.inl ⟨by rw [← Nat.mod_mul_right_mod n b b, hzero, Nat.zero_mod],
      by rw [hzero, Nat.zero_div]⟩
  · exact Or.inr ⟨by rw [← Nat.mod_mul_right_mod n b b, hmax, max_digits_mod hb' hb'],
      by rw [hmax, max_digits_div hb' hb']⟩

private theorem schmidt_bad_pairs_mod {b n : ℕ} (hb : 2 ≤ b) (h : ℕ)
    (hbad : ∀ k ≤ h, ¬schmidtGoodPair b n k) :
    n%b^(h+2) = 0 ∨ n%b^(h+2) = b^(h+2)-1 := by
  induction h with
  | zero =>
    have h₀ := hbad 0 (le_refl _)
    simp only [schmidtGoodPair, pow_zero, Nat.div_one] at h₀
    change n%b^2 = 0 ∨ n%b^2 = b^2-1
    have hlt : n%b^2 < b^2 := Nat.mod_lt n (pow_pos (by omega) _)
    by_cases hz : n%b^2 = 0
    · exact Or.inl hz
    · right
      have hp : 1 ≤ n%b^2 := Nat.one_le_iff_ne_zero.mpr hz
      exact (Nat.le_pred_of_lt hlt).antisymm (Nat.le_of_not_gt (fun h => h₀ ⟨hp, h⟩))
  | succ h ih =>
    let p := b^(h+1)
    have hp : 0 < p := pow_pos (by omega) _
    have hb' : 0 < b := by omega
    have dold : n%(p*b) = 0 ∨ n%(p*b) = p*b-1 := by
      simpa only [p, ← pow_succ] using ih (fun k hk => hbad k (by omega))
    have hnew := schmidt_bad_pair_digits (n := n/p) hb (by
      rw [schmidtGoodPair_quotient, add_zero]
      exact hbad (h+1) (le_refl _))
    have hmid := Nat.mod_mul_right_div_self n p b
    have hhi : n/b^(h+2)%b = n/p/b%b := by
      rw [Nat.div_div_eq_div_mul]
      rfl
    rw [show h+1+2 = (h+2)+1 by omega, Nat.mod_pow_succ, hhi, pow_succ b (h+1)]
    change n%(p*b)+(p*b)*(n/p/b%b) = 0 ∨
      n%(p*b)+(p*b)*(n/p/b%b) = p*b*b-1
    rcases dold with hz | hm
    · have hz' : n/p%b = 0 := by rw [← hmid, hz, Nat.zero_div]
      rcases hnew with hnz | hnm
      · left; rw [hz, hnz.2, Nat.mul_zero, Nat.add_zero]
      · omega
    · have hm' : n/p%b = b-1 := by rw [← hmid, hm, max_digits_div hp hb']
      rcases hnew with hnz | hnm
      · omega
      · right
        rw [hm, hnm.2]
        have he : p*b*b = p*b + p*b*(b-1) := by
          calc
            p*b*b = p*b*(1+(b-1)) := by congr 1; omega
            _ = _ := by rw [Nat.mul_add, Nat.mul_one]
        rw [he, Nat.sub_add_comm (Nat.mul_pos hp hb')]

/-- Consecutive bad pairs force every digit in the run to be zero, or every
digit to be maximal. The run begins at position a and uses h+2 digits. -/
theorem schmidt_bad_pair_block_mod {b n a h : ℕ} (hb : 2 ≤ b)
    (hbad : ∀ k ≤ h, ¬schmidtGoodPair b n (a+k)) :
    (n/b^a)%b^(h+2) = 0 ∨ (n/b^a)%b^(h+2) = b^(h+2)-1 := by
  apply schmidt_bad_pairs_mod hb
  intro k hk
  rw [schmidtGoodPair_quotient]
  exact hbad k hk


/-- A run of bad pairs isolates a higher quotient for every multiplier
below the corresponding radix power. A maximal run causes one borrow. -/
theorem schmidt_bad_pair_block_carry {b n a h : ℕ} (hb : 2 ≤ b) (hn : b^a ≤ n)
    (hbad : ∀ k ≤ h, ¬schmidtGoodPair b n (a+k)) :
    ∃ Y > 0,
      (∀ u : ℕ, 0 < u → u < b^(h+2) → (n*u)/b^(a+(h+2)) = Y*u) ∨
      (∀ u : ℕ, 0 < u → u < b^(h+2) → (n*u)/b^(a+(h+2)) = Y*u-1) := by
  let A := b^a
  let B := b^(h+2)
  let Q := A*B
  let y := n/Q
  let w := n%Q
  have hA : 0 < A := pow_pos (by omega) _
  have hB : 0 < B := pow_pos (by omega) _
  have hQ := Nat.mul_pos hA hB
  have hq : b^(a+(h+2)) = Q := pow_add _ _ _
  have hw : w < Q := Nat.mod_lt _ hQ
  have hn' : w + y*Q = n := Nat.mod_add_div' _ _
  have hmod := schmidt_bad_pair_block_mod hb hbad
  change (n/A)%B = 0 ∨ (n/A)%B = B-1 at hmod
  rw [← Nat.mod_mul_right_div_self n A B] at hmod
  change w/A = 0 ∨ w/A = B-1 at hmod
  rw [hq]
  rcases hmod with hz | hm
  · have hw' : w < A := Nat.div_eq_zero_iff.mp hz |>.resolve_left hA.ne'
    have hy : 0 < y := by
      by_contra hy
      rw [Nat.eq_zero_of_not_pos hy, Nat.zero_mul, Nat.add_zero] at hn'
      exact (not_lt_of_ge hn) (hn' ▸ hw')
    refine ⟨y, hy, Or.inl ?_⟩
    intro u hu hu'
    have he : n = y*Q+w := by rw [add_comm]; exact hn'.symm
    rw [he]
    apply schmidt_zero_run_high_quotient hQ
    calc
      w*u < A*u := Nat.mul_lt_mul_of_pos_right hw' hu
      _ ≤ Q := Nat.mul_le_mul_left _ hu'.le
  · let R := Q-w
    have hR : 0 < R := by dsimp [R]; omega
    have hRw : R ≤ A := by
      have hlow : (B-1)*A ≤ w := (Nat.le_div_iff_mul_le hA).mp hm.ge
      have he : Q = (B-1)*A+A := by
        calc
          Q = A*((B-1)+1) := by change A*B = _; congr 1; omega
          _ = _ := by rw [Nat.mul_add, Nat.mul_one, Nat.mul_comm A]
      dsimp [R]
      omega
    refine ⟨y+1, Nat.succ_pos _, Or.inr ?_⟩
    intro u hu hu'
    have he : n = (y+1)*Q-R := by
      change n = (y+1)*Q-(Q-w)
      rw [Nat.add_mul, Nat.one_mul]
      omega
    rw [he]
    apply schmidt_max_run_high_quotient (Nat.succ_pos _) hQ (Nat.mul_pos hR hu)
    calc
      R*u ≤ A*u := Nat.mul_le_mul_right _ hRw
      _ < Q := Nat.mul_lt_mul_of_pos_left hu' hA

/-- A run of bad pairs allows comparison with a fixed higher numeral
for all small multipliers; the borrow costs at most two good pairs. -/
theorem schmidt_bad_pair_block_count_transfer {b n a h : ℕ}
    (hb : 2 ≤ b) (hn : b^a ≤ n) (hbad : ∀ k ≤ h, ¬schmidtGoodPair b n (a+k)) :
    ∃ Y > 0, ∀ u : ℕ, 0 < u → u < b^(h+2) → ∀ S : Finset ℕ,
      (S.filter (schmidtGoodPair b (Y*u))).card ≤
        ((S.image (fun k => a+(h+2)+k)).filter (schmidtGoodPair b (n*u))).card+2 := by
  obtain ⟨Y, hY, hcase⟩ := schmidt_bad_pair_block_carry hb hn hbad
  refine ⟨Y, hY, fun u hu hu' S => ?_⟩
  have hc : (S.filter (schmidtGoodPair b ((n*u)/b^(a+(h+2))))).card ≤
        ((S.image (fun k => a+(h+2)+k)).filter (schmidtGoodPair b (n*u))).card := by
    apply card_le_card_of_injOn (fun k => a+(h+2)+k)
    · intro k hk
      obtain ⟨hk, hg⟩ := mem_filter.mp (mem_coe.mp hk)
      exact mem_coe.mpr (mem_filter.mpr ⟨mem_image_of_mem _ hk, schmidtGoodPair_quotient.mp hg⟩)
    · intro _ _ _ _ he
      exact Nat.add_left_cancel he
  rcases hcase with hz | hm
  · rw [hz u hu hu'] at hc
    omega
  · rw [hm u hu hu'] at hc
    have hpred := schmidt_good_pairs_card_le_pred_add_two hb (Nat.mul_pos hY hu) S
    omega


private theorem schmidt_lt_of_good_pair {b n k : ℕ} (hb : 2 ≤ b)
    (hg : schmidtGoodPair b n k) : k < n+1 := by
  have hb' : 1 < b := by omega
  have hp : 0 < b^k := pow_pos (by omega) _
  have hq : 1 ≤ n/b^k := hg.1.trans (Nat.mod_le _ _)
  have hn := (Nat.le_div_iff_mul_le hp).mp hq
  rw [Nat.one_mul] at hn
  exact ((Nat.lt_pow_self hb').trans_le hn).trans (Nat.lt_succ_self _)

/-- With enough digit positions and fewer good pairs than disjoint
blocks, one positive auxiliary numeral controls every small multiplier
through a higher quotient above the cutoff. -/
theorem schmidt_good_pairs_above_cutoff_comparison {b n K m h : ℕ}
    (hb : 2 ≤ b) (hh : 0 < h) (hn : b^(K+m*h) ≤ n)
    (hc : ((range (n+1)).filter (fun k => K ≤ k ∧ schmidtGoodPair b n k)).card < m) :
    ∃ Y > 0, ∀ u : ℕ, 0 < u → u < b^(h+1) →
      ((range (Y*u+1)).filter (schmidtGoodPair b (Y*u))).card ≤
        ((range (n*u+1)).filter (fun k => K ≤ k ∧ schmidtGoodPair b (n*u) k)).card+2 := by
  have hsub : ((Ico K (K+m*h)).filter (schmidtGoodPair b n)) ⊆
      (range (n+1)).filter (fun k => K ≤ k ∧ schmidtGoodPair b n k) := by
    intro k hk
    obtain ⟨hk, hg⟩ := mem_filter.mp hk
    exact mem_filter.mpr ⟨mem_range.mpr (schmidt_lt_of_good_pair hb hg), (mem_Ico.mp hk).1, hg⟩
  obtain ⟨i, hi, hbad⟩ := schmidt_exists_bad_pair_block ((card_le_card hsub).trans_lt hc)
  let a := K+i*h
  have ha : b^a ≤ n := (Nat.pow_le_pow_right (by omega : 0 < b) (Nat.add_le_add_left
    (Nat.mul_le_mul_right h hi.le) K)).trans hn
  obtain ⟨Y, hY, htransfer⟩ := schmidt_bad_pair_block_count_transfer (h := h-1) hb ha
    (fun k hk => hbad k (by omega))
  refine ⟨Y, hY, fun u hu hu' => ?_⟩
  have hlen : h-1+2 = h+1 := by omega
  rw [hlen] at htransfer
  have he := htransfer u hu hu' (range (Y*u+1))
  have hsub' : ((range (Y*u+1)).image (fun k => a+(h+1)+k)).filter (schmidtGoodPair b (n*u)) ⊆
      (range (n*u+1)).filter (fun k => K ≤ k ∧ schmidtGoodPair b (n*u) k) := by
    intro k hk
    obtain ⟨hk, hg⟩ := mem_filter.mp hk
    obtain ⟨j, _, rfl⟩ := mem_image.mp hk
    exact mem_filter.mpr ⟨mem_range.mpr (schmidt_lt_of_good_pair hb hg), Nat.le_add_right _ _ |>.trans
      (Nat.le_add_right _ _) |>.trans (Nat.le_add_right _ _), hg⟩
  exact he.trans (Nat.add_le_add_right (card_le_card hsub') _)


/-- Within a block with sufficiently many digits above the cutoff, every
exceptional index can be injected into the uncut exceptions for one
positive multiplier. The uncut threshold increases by two for borrows. -/
theorem schmidt_block_cutoff_exceptions_le_uncut {b r l K M m : ℕ}
    (hb : 2 ≤ b) (hr : 0 < r) (hM : 0 < M)
    (hsize : (m+1)*(r*M) ≤ M^2) (hl : b^(K+M^2) ≤ l) :
    ∃ Y > 0,
      ((range M).filter (fun j =>
        ((range (l*r^j+1)).filter (fun k => K ≤ k ∧ schmidtGoodPair b (l*r^j) k)).card ≤ m)).card ≤
      ((range M).filter (fun j =>
        ((range (Y*r^j+1)).filter (schmidtGoodPair b (Y*r^j))).card ≤ m+2)).card := by
  let goodAbove := fun n => ((range (n+1)).filter (fun k => K ≤ k ∧ schmidtGoodPair b n k)).card
  let bad := (range M).filter (fun j => goodAbove (l*r^j) ≤ m)
  change ∃ Y > 0, bad.card ≤ _
  by_cases hbad : bad.Nonempty
  · let j₀ := bad.min' hbad
    let x := l*r^j₀
    have hj₀ := (mem_filter.mp (min'_mem bad hbad)).2
    have hsize' : b^(K+(m+1)*(r*M)) ≤ x :=
      (Nat.pow_le_pow_right (by omega) (Nat.add_le_add_left hsize K)).trans
        (hl.trans (Nat.le_mul_of_pos_right _ (pow_pos hr _)))
    obtain ⟨Y, hY, hcompare⟩ := schmidt_good_pairs_above_cutoff_comparison hb (Nat.mul_pos hr hM)
      hsize' (show goodAbove x < m+1 from Nat.lt_succ_of_le hj₀)
    refine ⟨Y, hY, ?_⟩
    apply card_le_card_of_injOn (·-j₀)
    · intro j hj
      obtain ⟨hjM, hgj⟩ := mem_filter.mp (mem_coe.mp hj)
      have hj₀j : j₀ ≤ j := min'_le bad j (mem_coe.mp hj)
      have hjM' : j < M := mem_range.mp hjM
      have hjM'' : j-j₀ < M := (Nat.sub_le _ _).trans_lt hjM'
      have hu : r^(j-j₀) < b^(r*M+1) := by
        have hbase : r ≤ b^r := (Nat.lt_pow_self (by omega : 1 < b)).le
        calc
          _ ≤ (b^r)^(j-j₀) := Nat.pow_le_pow_left hbase _
          _ = b^(r*(j-j₀)) := (pow_mul b _ _).symm
          _ < _ := Nat.pow_lt_pow_right (by omega) (Nat.lt_succ_of_le
            (Nat.mul_le_mul_left r hjM''.le))
      have he : x*r^(j-j₀) = l*r^j := by
        rw [show x = l*r^j₀ from rfl, mul_assoc, ← pow_add, Nat.add_sub_of_le hj₀j]
      have hcomp := hcompare (r^(j-j₀)) (pow_pos hr _) hu
      rw [he] at hcomp
      exact mem_coe.mpr (mem_filter.mpr ⟨mem_range.mpr hjM'',
        hcomp.trans (Nat.add_le_add_right hgj 2)⟩)
    · intro i hi j hj hij
      have hi' := min'_le bad i (mem_coe.mp hi)
      have hj' := min'_le bad j (mem_coe.mp hj)
      change i-j₀ = j-j₀ at hij
      omega
  · refine ⟨1, Nat.one_pos, ?_⟩
    simp [not_nonempty_iff_eq_empty.mp hbad]

end Normality
