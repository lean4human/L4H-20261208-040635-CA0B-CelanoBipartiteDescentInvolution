-- trureturing-ref: 2c59c13aa5f9f7bccf16b802de9a1d3fc22cc71f
import Target
import D5.S3.Combinatorics.Graph.Eulerian.OriginalDescentInvolution

open D5.S3.Combinatorics.Graph.Eulerian.OriginalDescentInvolution

/-- Reverse the longest initial segment that induces an odd number of edges. -/
theorem wishpool_solution : wishpool_target_prop := by
  intro n arcs hOrientation _
  exact ⟨lastOddPrefixReversal arcs, problem_6_3 arcs hOrientation⟩
