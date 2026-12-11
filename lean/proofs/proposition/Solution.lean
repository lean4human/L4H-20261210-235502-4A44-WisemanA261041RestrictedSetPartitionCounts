-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.Partitions.WisemanA261041

open D5.S3.Combinatorics.Partitions.WisemanA261041

private def wisemanPartialPartitionEquiv (n : ℕ) :
    WisemanPartialPartition n ≃ PartialPartition n where
  toFun p := ⟨p.carrier, p.blocks⟩
  invFun p := ⟨p.carrier, p.blocks⟩
  left_inv := by
    intro p
    cases p
    rfl
  right_inv := by
    intro p
    cases p
    rfl

private def wisemanLeftEquiv (n : ℕ) : WisemanLeft n ≃ Left n :=
  (wisemanPartialPartitionEquiv n).subtypeEquiv (fun _ => Iff.rfl)

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n
  exact (Nat.card_congr (wisemanLeftEquiv n)).trans
    (D5.S3.Combinatorics.Partitions.WisemanA261041.result n)
