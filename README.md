# applygate demo: a plan that would replace a production database

This repository shows the [applygate](https://github.com/Flurit/applygate) plan check on a pull request. It runs on every pull request, after `terraform plan`, and comments its verdict next to the diff.

**See it:** [the demo pull request](https://github.com/Flurit/applygate-demo/pull/1). It turns on `storage_encrypted` for the orders database, which looks like a security fix. Terraform can only do that by destroying the database and creating a new one, and the plan says so in one line among many. applygate blocks it and says why.

## What is here

- [envs/prod/main.tf](envs/prod/main.tf): a Postgres database and a bucket.
- [.applygate.yaml](.applygate.yaml): `envs/prod` is a protected environment.
- [.github/workflows/plan.yml](.github/workflows/plan.yml): `terraform plan`, then `Flurit/applygate` with `comment: true`.

## What is not real

No AWS account is used. The provider has mock keys and never calls AWS, and [envs/prod/terraform.tfstate](envs/prod/terraform.tfstate) stands in for a database that already exists, so the plan runs with `-refresh=false`. The plan itself is what Terraform makes for this change.

## Use it in your pipeline

```yaml
- uses: Flurit/applygate@v0.8.0
  with:
    plan: tfplan
    working-directory: envs/prod
    comment: true   # needs permissions: pull-requests: write
```

Inputs, tiers and what the check looks at: [docs/ci.md](https://github.com/Flurit/applygate/blob/main/docs/ci.md).
