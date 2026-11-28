# BVL Migration check demo

This repository shows [BVL Migration check](https://github.com/bvl-dev-org/migration-check) on real pull requests. On
every pull request, the check applies the repository's Postgres migrations to an empty Postgres in CI, measures the locks
each statement takes, ranks the statements by the production table sizes, and posts one comment before the pull request
merges.

It holds a small shop's schema and what the check needs:

- `db/migrations/`: the migrations, applied in name order by `scripts/apply-new-migrations.sh` (plain psql).
- `db/sizes.txt`: production table sizes, in the output format of the
  [BVL sizes query](https://bvl.dev/docs/accounts#table-sizes). These are example sizes: the shop has no production
  database. `orders` is 11.4 GB, `customers` 157 MB and `feature_flags` 48 KB.
- `.github/workflows/bvl.yml`: the workflow. The licence key is the Actions secret `BVL_LICENSE_KEY`.

## The three pull requests

Each one adds one migration. Open it to read the comment the check posted.

1. [Add a gift note to orders, the lower-risk way](https://github.com/bvl-dev-org/migration-check-demo/pull/1): a
   nullable column after `SET lock_timeout`, and a new table.
2. [Index orders and customers by created_at](https://github.com/bvl-dev-org/migration-check-demo/pull/2): the same
   index on a large and a small table, without `CONCURRENTLY`.
3. [Change orders.id to bigint](https://github.com/bvl-dev-org/migration-check-demo/pull/3): the usual fix for an ID
   column that will run out, on the biggest table.

The check fails a pull request only when a statement needs a fix before merge.

## Add it to your repository

Follow [Get started](https://bvl.dev/docs/get-started): a plan, a licence key, the secret and this workflow with your
migration tool's command. Start with the free audit at [bvl.dev/audit](https://bvl.dev/audit).
