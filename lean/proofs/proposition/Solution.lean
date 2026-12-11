-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Geometry.FiniteGeometry.BartoliBorelloMarino44

open D5.S3.Geometry.FiniteGeometry in
theorem wishpool_solution : wishpool_target_prop := by
  intro F E _ _ _ _ _ hdeg hodd
  let U := BartoliBorelloMarino44.system F E (BartoliBorelloMarino44.difference F E)
  obtain ⟨hdim, htwo, hone, hmin, hcompare⟩ := BartoliBorelloMarino44.result F E hdeg hodd
  exact ⟨U, hdim, htwo, hone, hmin, fun s σ T heq => hcompare s σ T heq.le⟩
