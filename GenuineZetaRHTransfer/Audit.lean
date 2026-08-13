import GenuineZetaRHTransfer

/-!
# Ordered kernel dependency audit

One `#print axioms` command is recorded for every public theorem introduced by
this repository. CI checks this order against the theorem registry.
-/

#print axioms GenuineZetaRHTransfer.nativeZero_iff_riemannZetaZero
#print axioms GenuineZetaRHTransfer.riemannZetaZero_hasUniqueUniformAtlasEnergyBudget
#print axioms GenuineZetaRHTransfer.nativeGenuineZetaZeroIdentity_with_uniqueUniformAtlasEnergyBudget
