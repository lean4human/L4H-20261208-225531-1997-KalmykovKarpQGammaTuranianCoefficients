-- trureturing-ref: e1232e1d7d19b06c360ba2a2ced25cdf56be908e
import Target
import D5.S3.Analytic.QGammaTuran.Result

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Analytic.QGammaTuran.Result.result
  intro q hq0 hq1 g hg μ α β hα hβ hμ _ m
  exact h q hq0 hq1 g hg μ α β hα hβ hμ m
