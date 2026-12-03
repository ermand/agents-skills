# POK review checks

Use this as a change-triggered checklist, not a list of findings to manufacture. Source pointers were checked against backend commit `52f5fff8bb0c1d1e0631dad7cfcd17e4e6b3fb4c`. Re-read them at the reviewed revision. These are review leads, not guarantees about future code.

## Rulebook discovery

The original RPay review workflow names the following skills. Look in the project's and harness's available skills/rules. Load only applicable entries; if unavailable, use current repo rules and implementation and record the gap.

| Changed area | Rulebook names | Source leads |
|---|---|---|
| Public, internal, merchant, or Orderoo APIs | `rpay-api-implementation` | `lib/apis/**`, version-root registrations, `lib/middlewares/index.js` |
| Response serialization | `rpay-response-mappers` | `lib/resources/index.js`, `lib/resources/mappers/**`, `lib/server.js` |
| Schema or model changes | `rpay-migrations`, `rpay-models-and-associations` | `migrations/**`, `lib/db/models/**`, `lib/db/associations.js`, `lib/db/index.js` |
| Scopes, roles, credentials, new permissions | `rpay-auth-and-permissions` | `lib/auth/strategies.js`, `lib/helpers/permissions/index.js`, role models/bootstrap |
| Scheduled work | `rpay-cron-jobs` | `lib/apis/v1/cron/**`, `lib/cronJobs/CronJobs.js` |
| Pricing, currency, fees | `rpay-commission-calculator` | `lib/commissionCalculators/**`, `lib/helpers/utils/index.js` |
| Issuing authorizations/clearing | `rpay-card-authorization-and-clearing` | `lib/apis/v1/rPayCard/authorize/**`, `clearing/**`, `lib/services/card/**` |
| Acquiring providers | `rpay-cybersource`, `rpay-procard` | Relevant routes/models, `lib/services/classes/**`, provider config |
| Microservice contracts | `rpay-grpc-service-integration` | `lib/services/classes/**`, `mockClasses/**`, `lib/grpc/protos/**` where present |
| Application status/envelope | `rpay-server-status-codes` | Model `serverStatusCodes.js`, ServerStatus seed/migrations, `lib/server.js` |
| Tests | `rpay-testing` | `test/helpers/**`, adjacent tests, `.labrc.cjs`, `lib/db/helpers.js` |

Specialist agents such as `model-association-reviewer` or `payment-path-security-reviewer` are optional when actually available. Give them the frozen source, relevant rules, and concrete questions. Verify their findings before publication.

## Money, balances, and atomicity

Trigger for transfers, payments, exchanges, refunds, cards, commissions, vouchers/cashback, or any spendability change.

- Trace money through `Transaction` and `Bookkeeping`. Inspect the actual type-specific `start`, `confirm`, `cancel`, and `complete` branches and method signatures; their names do not promise identical semantics. A database rollback does not undo a provider charge.
- `Bookkeeping.prototype.start/confirm/cancel` currently return early. Stored `Account.totalAmount/frozenAmount/availableAmount` columns are not maintained as a ledger cache. `getBalanceData(date, dbTransaction)` derives balances from `lib/queries/accountBalanceOnDate.js`; `setBalanceData` refreshes an instance. Trace where a value came from before declaring it stale.
- `getBalanceData` calls `readDb.query` and accepts the DB transaction as its second argument. For spending decisions, establish primary-connection visibility, locking before the authoritative check, and reuse of the same transaction for balance reads, state updates, and ledger writes. Display-only replica reads are a different consistency requirement.
- `Transaction.start` currently takes `LOCK.NO_KEY_UPDATE` on the initiating account when present. Check every involved mutable entity, consistent lock ordering, and any new call path that bypasses this protection. Merely wrapping work in `sequelize.transaction` does not serialize concurrent spends.
- Derive expected debit/credit legs for the transaction type, including fees and FX. Reconcile by currency with the applicable settlement/clearing accounts. Do not demand equal numeric debit/credit amounts across different currencies or insist every external deposit has two local legs.
- Validate amount sign, finiteness, currency/account compatibility, limits, fee basis, min/max, override precedence, FX direction, and rounding at the actual boundary. Money currently uses FLOAT in places. Reuse `roundAmount`/`roundAmountWithFloor` with the required precision; their default is two decimals but some ledger calculations use four. A rounding helper alone does not prove arithmetic correct.
- Holds, `isLocked`/`lockReason`, vouchers, and cashback affect spendable funds. Inspect pending, confirmed, partially refunded, refunded, cancelled, and settlement-locked cases relevant to the change. Bound cumulative partial refunds under concurrency against the permitted remaining amount, not just the original amount per request.
- If schemas or constraints change, verify deployed migrations and existing rows. A model declaration is not proof the production constraint exists.

## Retries, providers, and scheduled work

Trigger for callbacks/webhooks, acquiring/issuing, SEPA/IBAN, wire reconciliation, utility payments, SDK capture/refund, cron jobs, or microservice requests.

- Locate the idempotency key and its scope. Check a durable unique constraint or equivalent serialization, atomic claim, stable retry key, request-payload consistency, and correct response on replay. A `findOne` followed by `create` can race; an upstream or provider guarantee may legitimately cover it if verified.
- Trace duplicate, delayed, out-of-order, and concurrent events, including two cron invocations and callback/cron overlap. Verify terminal-state guards and that only one worker can apply each financial effect.
- Model timeout as an unknown provider outcome until evidence resolves it. Inspect provider-success/DB-rollback and DB-commit/process-crash boundaries. Check retry/reconciliation, compensation, and whether notification/fiscalisation failures accidentally repeat the payment.
- Validate callback credentials/signature using the provider's real contract and request representation. Bind provider references, amount, currency, and target account to persisted intent; a trusted sender still supplies data requiring validation.
- Read actual protobuf/client/provider contracts when available. Check enum mappings, optional fields, deadlines, errors, and real/mock parity. Missing external source means a stated limit, not an invented provider guarantee.
- Follow route registration to prove cron/API reachability. Inspect early returns and disabled jobs. Check batching, checkpoints, bounded retries, and isolation between failed records.
- Inspect `lib/services/utilityServices.js` and card-service wiring before executing code. At the inspected revision, fiscalisation, fiscal invoices, car insurance, and PRO Card acquiring use real implementations outside production too.

## Authorization and sensitive data

Trigger for routes, auth, account/merchant/card selection, credentials, exports, or mappers.

- Inspect the JWT `authType` branch and route scopes together with object ownership. A role/permission or a Joi-valid UUID does not establish access to the supplied account, merchant branch, job position, pocket, card, order, or transaction.
- Trace `request.pre` guards and their order; verify frozen/disabled accounts, KYC, limits, revoked permissions, internal/cron/SDK boundaries, and merchant-parent access where the product contract requires them. Do not invent AML/KYC policy or claim PCI/GDPR compliance from code inspection.
- Verify new permissions through the actual permission insertion/bootstrap/count logic and tests. Cite a count requirement only when the current implementation/rulebook establishes it.
- Inspect request mass assignment, SQL replacements/binds and dynamic identifiers, user-controlled URLs, file paths/uploads, and webhook trust boundaries where changed.
- Check mapper allowlists and logs/error telemetry for tokens, secrets, full PAN, CVV, PIN, private keys, bank details, and personal/KYC data. Describe exposure without reproducing sensitive values. Restrict retention/access according to documented policy.

## API, schema, and operational compatibility

Trigger for routes, resources, schema, config, dependencies, reports, or deployment behavior.

- Hapi routes use `options`, Joi, scoped auth and `pre` guards; handlers consume `request.pre` and return resource-mapped data. Verify version-root mounting, plugin identity, and required Swagger metadata. Keep domain logic in its established layer.
- Preserve versioned public contracts, response fields/types/nullability, pagination semantics, HTTP status, and Boom plus model `serverStatusCode` behavior. `lib/server.js` rewrites the envelope; returning raw models or hand-building the envelope can leak data or change clients' behavior.
- Match models and `lib/db/associations.js` to production migrations. Check `up`/`down`, compatibility during rolling deployment, existing-data backfills, uniqueness/nullability/FK behavior, and disruptive table locks. A rollback that discards financial history needs explicit treatment; an empty `down` is not evidence of reversibility.
- `sequelize.sync()` at boot does not replace migrations for deployed tables. Verify soft-delete behavior per model; raw SQL must preserve applicable tenant and `deletedAt` filters.
- Inspect zero/false/missing config semantics, numeric parsing, allowlist/flag precedence, and test/mock/production differences. In particular, `parseFloat(value) || fallback` treats zero as missing. Only flag a changed path with a concrete consequence.
- Check query counts and bounds, report pagination, expensive per-row balance queries, event-loop blocking, pool pressure, and network calls while holding DB locks. Describe the growth pattern or measured evidence; do not invent latency numbers.
- Review direct and transitive dependency changes, lockfile consistency, relevant changelogs, and evidence-backed advisories. Trace which configured build/test/deploy jobs actually run rather than assuming a green badge covers the payment path.

## Simplicity baseline

Use these Fowler smells as optional judgment calls, not automatic violations. Repo conventions override them. Skip formatter-enforced details; recommend the smallest change that removes a real maintenance cost.

| Smell | What to examine and smallest useful remedy |
|---|---|
| Mysterious Name | Unclear domain meaning; rename to the behavior or value. |
| Duplicated Code | Repeated business rule that can diverge; reuse the canonical implementation. |
| Feature Envy | Logic coupled to another model's internals; move it to its owner when that reduces coupling. |
| Data Clumps | Fields repeatedly passed together; group only when the relationship is real. |
| Primitive Obsession | Repeated parsing/validation of a domain value; use an existing domain helper/type. |
| Repeated Switches | Duplicated type dispatch; share the rule or dispatch when it removes repetition. |
| Shotgun Surgery | One rule scattered across modules; put that rule in one owning layer. |
| Divergent Change | Unrelated responsibilities in one module; separate the responsibility introduced here. |
| Speculative Generality | Unused modes, hooks, factories, or configuration; remove the unneeded flexibility. |
| Message Chains | Caller depends on a long object-navigation path; expose the needed operation on its owner. |
| Middle Man | Pass-through wrapper adds no policy or stable boundary; call directly. |
| Refused Bequest | Inheritance contract mostly ignored; narrow the contract or use composition. |

Respect CommonJS and established JavaScript patterns. A TypeScript rewrite, new money library, dispatcher, or broad decomposition is not a default review fix. Large legacy files are context; report added coupling or complexity with a concrete consequence.

## Regression evidence

Choose cases based on changed behavior: valid operation; invalid/negative/zero/boundary amount; insufficient funds including fees/holds; other-owner/merchant access; duplicate/replayed event; concurrent spend/refund; provider timeout/rejection; provider success followed by local failure; partial/full refund limits; config precedence; existing-data migration; versioned response/error shape.

Prefer actual Hapi injection/model integration assertions for persistence and ownership. Mock providers, not the ledger or transaction boundaries being tested. A sequential replay test does not prove concurrent idempotency; an in-memory provider mock does not prove real contract parity. Require a concrete missing case, not an arbitrary coverage percentage or a test per helper.
