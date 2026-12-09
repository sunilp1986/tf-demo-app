# tf-demo-app

Demo consumer repo written for **Terraform 0.11**. It calls the in-house module
`terraform-demo-pets` at `v1.0.0`. State is local, so no cloud account is needed.

## Baseline (before the upgrade)

```bash
./tf.sh 0.11.14 init -verify-plugins=false
./tf.sh 0.11.14 plan
```

Notes for 0.11:
- `-verify-plugins=false` is required on init. 0.11 cannot verify HashiCorp's current signing key.
- Providers are pinned (`random ~> 2.3`, `local ~> 1.4`) because newer provider releases need plugin protocol 5, which 0.11 does not support.
- The baseline was applied once, so a local `terraform.tfstate` and `out/demo.txt` exist (both git-ignored). The module's v2.0.0 file rename shows up as a replace against this state.

Do not apply as part of the upgrade demo. Apply is only needed if you want existing state to experiment with.

## What the upgrade should exercise

| Stage | Terraform | Module tag | What to expect |
|---|---|---|---|
| 0 | 0.11.14 | v1.0.0 | Baseline, plan clean |
| 1 | 0.12.31 | v1.1.0 | `terraform 0.12upgrade` rewrites HCL syntax |
| 2 | 0.13.7 | v1.1.0 | `terraform 0.13upgrade` adds required_providers |
| 3 | 0.14.11 | v1.1.0 | lock file created |
| 4 | 0.15.5 | v1.1.0 | |
| 5 | 1.0.x | v1.1.0 | |
| 6 | latest 1.x | v2.0.0 | Caller must rename `name_prefix` to `prefix`, add `environment`, rename output `pet_names` to `names`. Plan shows the output file being replaced, so the power must stop and report it. |

Repos: https://github.com/sunilp1986/terraform-demo-pets and https://github.com/sunilp1986/tf-demo-app
