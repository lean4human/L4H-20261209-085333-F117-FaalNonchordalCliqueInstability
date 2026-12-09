-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Combinatorics.Graph.CliquePolynomial.FaalNonStable

theorem wishpool_solution : wishpool_target_prop := by
  intro r hr
  obtain ⟨V, finiteV, decEqV, G, _decAdj, B, hConnected, hFree, hNonChordal, hUnstable⟩ :=
    D5.S3.Combinatorics.Graph.CliquePolynomial.FaalNonStable.result r hr
  exact ⟨V, finiteV, decEqV, G, B, hConnected.2, hFree, hNonChordal, hUnstable⟩
