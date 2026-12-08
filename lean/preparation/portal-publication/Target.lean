import Mathlib.Data.Int.Basic

/-- A solution of (17) in strictly increasing complementary positive integer sequences. -/
structure KimberlingMosesBoundarySolution (u v : Int) (k : Nat) (c : Int) (a b : Nat → Nat) : Prop where
  a_positive : ∀ n, 0 < a n
  b_positive : ∀ n, 0 < b n
  a_increasing : ∀ ⦃i j : Nat⦄, i < j → a i < a j
  b_increasing : ∀ ⦃i j : Nat⦄, i < j → b i < b j
  disjoint : ∀ i j, a i ≠ b j
  covers : ∀ x, 0 < x → (∃ i, a i = x) ∨ (∃ j, b j = x)
  first_b : b 0 = 1
  equation : ∀ n, (a n : Int) = u * (b n : Int) + v * (b (n + k) : Int) + c

/-- The explicit offset used in Table 6, §6, p. 17. -/
def kimberlingMosesTableOffset (u v : Int) (k : Nat) : Int :=
  2 - u - v + (k : Int) - v * (k : Int)

def kimberlingMosesDeviation (u v : Int) (a : Nat → Nat) (n : Nat) : Int :=
  (a n : Int) - (u + v + 1) * (n : Int)

/-- The two-sided unboundedness prediction following Table 6, in the parameter range of (17). -/
def wishpool_target_prop : Prop :=
  ∀ (u v : Int) (k : Nat), 1 ≤ u → u ≤ v → 1 ≤ k → kimberlingMosesTableOffset u v k ≠ 0 →
    ∀ (a b : Nat → Nat), KimberlingMosesBoundarySolution u v k (kimberlingMosesTableOffset u v k) a b →
      (∀ L : Int, ∃ n : Nat, kimberlingMosesDeviation u v a n < L) ∧
      (∀ U : Int, ∃ n : Nat, U < kimberlingMosesDeviation u v a n)
