import Mathlib

def WangQinXiaLoopless.directProduct {V W : Type}
    (G : SimpleGraph V) (H : SimpleGraph W) : SimpleGraph (V × W) where
  Adj x y := G.Adj x.1 y.1 ∧ H.Adj x.2 y.2
  symm := ⟨fun _ _ h => ⟨h.1.symm, h.2.symm⟩⟩
  loopless := ⟨fun _ h => G.irrefl h.1⟩

def WangQinXiaLoopless.TwinFree {V : Type} (G : SimpleGraph V) : Prop :=
  Function.Injective G.neighborSet

def WangQinXiaLoopless.Coprime {V W : Type} (G : SimpleGraph V) (H : SimpleGraph W) : Prop :=
  ¬ ∃ (d a b : ℕ) (F : Fin d → Fin d → Prop)
      (G' : Fin a → Fin a → Prop) (H' : Fin b → Fin b → Prop),
    1 < d ∧ Symmetric F ∧ Symmetric G' ∧ Symmetric H' ∧
      Nonempty (RelIso G.Adj (fun x y : Fin a × Fin d => G' x.1 y.1 ∧ F x.2 y.2)) ∧
      Nonempty (RelIso H.Adj (fun x y : Fin b × Fin d => H' x.1 y.1 ∧ F x.2 y.2))

def WangQinXiaLoopless.StablePair {V W : Type} (G : SimpleGraph V) (H : SimpleGraph W) : Prop :=
  ∀ f : WangQinXiaLoopless.directProduct G H ≃g WangQinXiaLoopless.directProduct G H,
    ∃ (α : G ≃g G) (β : H ≃g H), ∀ p : V × W, f p = (α p.1, β p.2)

def WangQinXiaLoopless.StableGraph {V : Type} (G : SimpleGraph V) : Prop :=
  WangQinXiaLoopless.StablePair G (⊤ : SimpleGraph (Fin 2))

def WangQinXiaLoopless.Nontrivial {V W : Type} (G : SimpleGraph V) (H : SimpleGraph W) : Prop :=
  WangQinXiaLoopless.Coprime G H ∧ G.Connected ∧ H.Connected ∧
    WangQinXiaLoopless.TwinFree G ∧ WangQinXiaLoopless.TwinFree H ∧
    ((G.IsBipartite ∧ ¬ H.IsBipartite) ∨ (¬ G.IsBipartite ∧ H.IsBipartite))

def wishpool_target_prop : Prop :=
  ∀ (V W : Type) [Fintype V] [Fintype W] (Γ : SimpleGraph V) (sigma : SimpleGraph W),
    WangQinXiaLoopless.Nontrivial Γ sigma → sigma.IsBipartite →
      (WangQinXiaLoopless.StablePair Γ sigma ↔ WangQinXiaLoopless.StableGraph Γ)
