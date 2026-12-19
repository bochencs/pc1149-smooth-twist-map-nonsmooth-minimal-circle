import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Dynamics.FixedPoints.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
Algebra for the separatrix replacement. The action identity uses arbitrary
iterates of an arbitrary map. The slope inequalities use oriented tangents
in physical coordinates.
-/

namespace TwistCircle
open Function

variable {X : Type*}

noncomputable def action (f : X → X) (S : X → ℝ) (n : ℕ) (x : X) : ℝ :=
  ∑ i ∈ Finset.range n, S (f^[i] x)

theorem action_add (f : X → X) (S : X → ℝ) (n k : ℕ) (x : X) :
    action f S (n + k) x = action f S n x + action f S k (f^[n] x) := by
  induction k with
  | zero => simp [action]
  | succ k ih =>
    rw [← Nat.add_assoc, show action f S (n + k + 1) x =
      action f S (n + k) x + S (f^[n + k] x) by
        simp only [action, Finset.sum_range_succ], ih]
    rw [Nat.add_comm n k, Function.iterate_add_apply, add_assoc]
    simp only [action, Finset.sum_range_succ]

theorem action_commutes (f : X → X) (S : X → ℝ) (q M : ℕ) (x : X) :
    action f S M (f^[q] x) - action f S M x =
    action f S q (f^[M] x) - action f S q x := by
  have h := action_add f S q M x
  rw [Nat.add_comm q M, action_add] at h
  linarith only [h]

/-- Integrated exactness and the chart transition give zero mean kick. -/
theorem zero_flux (f : X → X) (S : X → ℝ) (q M : ℕ) (x : X)
    (ε P J hDiff kDiff c : ℝ) (hε : 0 < ε)
    (hstart : hDiff = action f S q x + c)
    (hend : kDiff = action f S q (f^[M] x) + c)
    (hint : ε * (J - P) + kDiff - hDiff =
      action f S M (f^[q] x) - action f S M x) :
    P - J = 0 := by
  rw [action_commutes] at hint
  exact (mul_eq_zero.mp (show ε * (P - J) = 0 by
    linarith only [hstart, hend, hint])).resolve_left hε.ne'

theorem choose_trace (p q r s A : ℝ) (hq : 0 < q)
    (hdet : p*s - q*r = 1) :
    ∃ c : ℝ, p + (s + c*q) = A + A⁻¹ ∧ p*(s + c*q) - q*(r + c*p) = 1 := by
  refine ⟨(A + A⁻¹ - p - s) / q, ?_, ?_⟩
  · rw [div_mul_cancel₀ _ hq.ne']
    ring
  · linear_combination hdet

/-- Here a,b are the positive horizontal components of the outgoing
tangent and the reversed incoming tangent. The middle passage yields
weighted mean slopes with opposite weights enhanced by the multiplier. -/
theorem slope_persistence (a b R L δ : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hgap : L < R) (hd : 0 < δ) :
    ∃ A₀ : ℝ, ∀ A : ℝ, A₀ < A →
      L < (a*R + A*b*L)/(a + A*b) ∧
      (a*R + A*b*L)/(a + A*b) < L + δ ∧
      R - δ < (A*a*R + b*L)/(A*a + b) ∧
      (A*a*R + b*L)/(A*a + b) < R ∧
      (a*R + A*b*L)/(a + A*b) < (A*a*R + b*L)/(A*a + b) := by
  refine ⟨max 1 (max (a*(R-L)/(δ*b)) (b*(R-L)/(δ*a))), ?_⟩
  intro A hA
  obtain ⟨hone, hc⟩ := max_lt_iff.mp hA
  obtain ⟨hleft, hright⟩ := max_lt_iff.mp hc
  have hA' : 0 < A := by linarith
  have hl := (div_lt_iff₀ (mul_pos hd hb)).mp hleft
  have hr := (div_lt_iff₀ (mul_pos hd ha)).mp hright
  have hp : 0 < a + A*b := by positivity
  have hq : 0 < A*a + b := by positivity
  refine ⟨(lt_div_iff₀ hp).mpr ?_, (div_lt_iff₀ hp).mpr ?_,
    (lt_div_iff₀ hq).mpr ?_, (div_lt_iff₀ hq).mpr ?_,
    (div_lt_div_iff₀ hp hq).mpr ?_⟩
  · nlinarith only [mul_pos ha (sub_pos.mpr hgap)]
  · nlinarith only [hl, mul_pos hd ha]
  · nlinarith only [hr, mul_pos hd hb]
  · nlinarith only [mul_pos hb (sub_pos.mpr hgap)]
  · have hv : 0 < a*b*(R-L)*(A-1)*(A+1) :=
      mul_pos (mul_pos (mul_pos (mul_pos ha hb) (sub_pos.mpr hgap))
        (sub_pos.mpr hone)) (by linarith)
    linarith only [hv]


/-- When the orbit covers persist at arbitrarily fine scales, every
initial phase has dense forward orbit. -/
theorem minimal_of_covers [MetricSpace X] (f : X → X)
    (mesh : ℕ → ℝ) (length : ℕ → ℕ)
    (small : ∀ ε : ℝ, 0 < ε → ∃ j, 2*mesh j < ε)
    (covers : ∀ j (x y : X), ∃ k ≤ length j, dist (f^[k] x) y < 2*mesh j)
    (x : X) : Dense (Set.range fun k : ℕ => f^[k] x) := by
  intro y
  rw [Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨j, hj⟩ := small ε hε
  obtain ⟨k, _, hk⟩ := covers j x y
  exact ⟨f^[k] x, ⟨k, rfl⟩, by rw [dist_comm]; exact hk.trans hj⟩

/-- The retained chord tests contradict uniform continuity of the derivative
of the real lift. A periodic continuous derivative is uniformly continuous. -/
theorem chord_obstruction (g : ℝ → ℝ)
    (chords : ∀ η : ℝ, 0 < η → ∃ x y z : ℝ, x < y ∧ y < z ∧ z - x < η ∧
      5 < (g z - g y)/(z-y) - (g y-g x)/(y-x))
    (hd : Differentiable ℝ g) : ¬ UniformContinuous (deriv g) := by
  intro hc
  obtain ⟨δ, hδ, h⟩ := Metric.uniformContinuous_iff.mp hc 5 (by norm_num)
  obtain ⟨x, y, z, hxy, hyz, hspan, hgap⟩ := chords δ hδ
  obtain ⟨u, hu, eu⟩ := exists_deriv_eq_slope g hxy hd.continuous.continuousOn
    hd.differentiableOn
  obtain ⟨v, hv, ev⟩ := exists_deriv_eq_slope g hyz hd.continuous.continuousOn
    hd.differentiableOn
  have hdist : dist v u < δ := by
    rw [Real.dist_eq, abs_of_pos (sub_pos.mpr (hu.2.trans hv.1))]
    linarith only [hu.1, hv.2, hspan]
  have hsmall := h hdist
  rw [Real.dist_eq, eu, ev, abs_lt] at hsmall
  exact (not_lt_of_ge hsmall.2.le) hgap

#print axioms minimal_of_covers
#print axioms chord_obstruction
#print axioms zero_flux
#print axioms choose_trace
#print axioms slope_persistence

end TwistCircle

