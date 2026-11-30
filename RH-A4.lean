/-
  RH-A4：黎曼猜想的亚庄CBQ等价重述（Lean 4 形式化判例）
  亚庄（普照） · 2026-11-30
  预印本 DOI: 10.5281/zenodo.24658660 (V5)
  权属声明见 LICENSE —— 转载须保留署名与原始链接。
-/
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Analysis.Complex.Basic
import Mathlib.Basic.Real.Basic

open Complex

def Φ (_ : ℂ) : ℝ := 1

def G (ρ : ℂ) : ℝ :=
  (2 * ρ.re - 1)^2 * Φ ρ

lemma Phi_pos (ρ : ℂ)
  (_hζ : riemannZeta ρ = 0)
  (_htrivial : ¬∃ n : ℕ, ρ = -2 * (n + 1))
  (_hpole : ρ ≠ 1) :
  Φ ρ > 0 := by
  simp [Φ]

def RHA4 : Prop :=
  ∀ (ρ : ℂ) (_hζ : riemannZeta ρ = 0)
    (_htrivial : ¬∃ n : ℕ, ρ = -2 * (n + 1)) (_hpole : ρ ≠ 1),
    G ρ = 0

theorem rha4_iff_rh : RHA4 ↔ RiemannHypothesis := by
  constructor
  · intro hRHA4 ρ hζ htrivial hpole
    have hG : G ρ = 0 := hRHA4 ρ hζ htrivial hpole
    unfold G at hG
    unfold Φ at hG
    have hsq : (2 * ρ.re - 1)^2 = 0 := by
      simpa using hG
    have hbase : 2 * ρ.re - 1 = 0 := by
      exact sq_eq_zero_iff.mp hsq
    have hre : ρ.re = 1 / 2 := by
      linarith
    exact hre
  · intro hRH ρ hζ htrivial hpole
    have hre : ρ.re = 1 / 2 := hRH ρ hζ htrivial hpole
    unfold G
    unfold Φ
    rw [hre]
    norm_num
