import Mathlib.Algebra.Group.Equiv.Defs
import Mathlib.Data.Finset.Card
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Order.Bounds.Basic

/-- A filled cell records its row, column and entry in one shared label set. -/
abbrev ChernevPrimeSquares.Cell (n : ℕ) := Fin n × Fin n × Fin n

def ChernevPrimeSquares.IsFunctional {n : ℕ}
    (cells : Finset (ChernevPrimeSquares.Cell n)) : Prop :=
  ∀ i j x y : Fin n, (i, j, x) ∈ cells → (i, j, y) ∈ cells → x = y

/-- A realization uses a single bijection for all three positions of each cell. -/
def ChernevPrimeSquares.Realizes {n : ℕ}
    (cells : Finset (ChernevPrimeSquares.Cell n)) (G : Type) [Group G] : Prop :=
  ∃ e : Fin n ≃ G, ∀ c ∈ cells, e c.1 * e c.2.1 = e c.2.2

def ChernevPrimeSquares.Identifies {n : ℕ}
    (cells : Finset (ChernevPrimeSquares.Cell n)) : Prop :=
  (∃ (G : Type) (_ : Group G), ChernevPrimeSquares.Realizes cells G) ∧
    ∀ (G H : Type) [Group G] [Group H],
      ChernevPrimeSquares.Realizes cells G → ChernevPrimeSquares.Realizes cells H →
        Nonempty (G ≃* H)

def ChernevPrimeSquares.identifyingSizes (n : ℕ) : Set ℕ :=
  {m | ∃ cells : Finset (ChernevPrimeSquares.Cell n),
    ChernevPrimeSquares.IsFunctional cells ∧ ChernevPrimeSquares.Identifies cells ∧
      cells.card = m}

/-- The prime-square lower bound and three exact minima in the follow-up to §6. -/
def wishpool_target_prop : Prop :=
  (∀ p k : ℕ, p.Prime → 2 ^ k < p → (3 * k).choose 2 < p ^ 2 →
    ∀ m ∈ ChernevPrimeSquares.identifyingSizes (p ^ 2), k + 1 ≤ m) ∧
  IsLeast (ChernevPrimeSquares.identifyingSizes 49) 3 ∧
  IsLeast (ChernevPrimeSquares.identifyingSizes 121) 4 ∧
  IsLeast (ChernevPrimeSquares.identifyingSizes 289) 5
