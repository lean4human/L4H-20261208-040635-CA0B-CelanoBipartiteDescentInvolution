import Mathlib.Algebra.Ring.Int.Defs
import Mathlib.Algebra.Ring.Parity
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Sym.Sym2

/-- A finite arc set encodes an orientation of a simple graph when each arc has
    distinct endpoints and its reverse is absent. -/
def celanoSimpleOrientation {n : ℕ} (arcs : Finset (Fin n × Fin n)) : Prop :=
  ∀ e ∈ arcs, e.1 ≠ e.2 ∧ e.swap ∉ arcs

/-- A bipartition assigns each vertex to one of two parts and separates the endpoints of every arc. -/
def celanoBipartite {n : ℕ} (arcs : Finset (Fin n × Fin n)) : Prop :=
  ∃ part : Fin n → Bool, ∀ e ∈ arcs, part e.1 ≠ part e.2

/-- The vertices in the first `k` positions of an order listed from lowest label to highest. -/
def celanoPrefixVertices {n : ℕ} (order : Equiv.Perm (Fin n)) (k : ℕ) : Finset (Fin n) :=
  (Finset.univ.filter fun i : Fin n => i.val < k).map order.toEmbedding

/-- The undirected edges induced by that prefix. -/
def celanoInducedEdges {n : ℕ} (arcs : Finset (Fin n × Fin n))
    (order : Equiv.Perm (Fin n)) (k : ℕ) : Finset (Sym2 (Fin n)) :=
  (arcs.filter fun e => e.1 ∈ celanoPrefixVertices order k ∧
    e.2 ∈ celanoPrefixVertices order k).image (fun e => Sym2.mk e.1 e.2)

/-- Celano, Sieger and Spiro, Definition 1.3. -/
def celanoEvenSequence {n : ℕ} (arcs : Finset (Fin n × Fin n))
    (order : Equiv.Perm (Fin n)) : Prop :=
  ∀ k : ℕ, 1 ≤ k → k ≤ n → Even (celanoInducedEdges arcs order k).card

/-- A descent is an arc whose tail has a strictly larger label than its head. -/
def celanoDescentCount {n : ℕ} (arcs : Finset (Fin n × Fin n))
    (labeling : Equiv.Perm (Fin n)) : ℕ :=
  (arcs.filter fun e => labeling e.2 < labeling e.1).card

/-- Celano, Sieger and Spiro, Problem 6.3. Supply the explicit involution as the witness. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (arcs : Finset (Fin n × Fin n)),
    celanoSimpleOrientation arcs → celanoBipartite arcs →
    ∃ phi : Equiv.Perm (Fin n) → Equiv.Perm (Fin n),
      Function.Involutive phi ∧
      (∀ labeling, phi labeling = labeling ↔ celanoEvenSequence arcs labeling.symm) ∧
      (∀ labeling, phi labeling ≠ labeling →
        (-1 : ℤ) ^ celanoDescentCount arcs labeling =
          -((-1 : ℤ) ^ celanoDescentCount arcs (phi labeling)))
