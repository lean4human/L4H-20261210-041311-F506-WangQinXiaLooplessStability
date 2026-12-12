-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Combinatorics.Graph.Products.WangQinXiaLooplessStabilityRefutation

open D5.S3.Combinatorics.Graph.Products.WangQinXiaLooplessStabilityRefutation (result)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro holds
  apply result
  intro V W finiteV finiteW Γ sigma hNontrivial hBipartite
  obtain ⟨hCoprime, hConnectedΓ, hConnectedSigma, hTwinFreeΓ, hTwinFreeSigma, hOneBipartite⟩ :=
    hNontrivial
  have hCoprimeTarget : WangQinXiaLoopless.Coprime Γ sigma := by
    rintro ⟨d, a, b, F, G', H', hd, hF, hG', hH', eΓ, eSigma⟩
    exact hCoprime ⟨d, a, b, ⟨F, hF⟩, ⟨G', hG'⟩, ⟨H', hH'⟩, hd, eΓ, eSigma⟩
  exact @holds V W finiteV finiteW Γ sigma
    ⟨hCoprimeTarget, hConnectedΓ, hConnectedSigma, hTwinFreeΓ, hTwinFreeSigma, hOneBipartite⟩
    hBipartite
