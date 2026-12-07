# Vendored Agafonov proof

Copyright 2026 Xiang Huang. Licensed under the [Apache License, Version 2.0](LICENSE).

The original 23-file T19 subset contains the transitive Agafonov-source imports of
`Agafonov.AgafonovTheorem` and `Agafonov.RealNormality`. The T19 files and license
are byte-for-byte copies from revision
`9b72ace84798af53333c64df723887e5659356ca`.
The original dependency pins are Lean `v4.31.0-rc2` and Mathlib
`96fd0fff3b8837985ae21dd02e712cb5df72ec05`.
The [local archive](../../library/external/finite-state-randomness-public-9b72ace.tar.gz)
has SHA-256 `76a85159af94544932c019fcdf238d32d6e11e9262b0a6374b8153e94dd872c1`.
The upstream third-party notice covers the separate MOD3 development, which
is outside this import closure.

The [local bridge](../Normality/FiniteStateSelection.lean) connects the
vendored normality predicate to the project's symbolic stream definition.
The source revision is also recorded in [reference R90](../../library/REFERENCES.md).
[Upstream revision](https://github.com/xiangyazi24/finite-state-randomness-public/tree/9b72ace84798af53333c64df723887e5659356ca).

## T18 compression extension

The T18 drafts add 81 Agafonov files and five
[DoobSelection files](../DoobSelection/README.md). Together with the
previous copies, they supply the exact transitive source closure of
`Agafonov.Becher.A2Plain` and `Agafonov.FSD.CompressionCharacterization`.
All sources use the same pinned R90 revision. Adapted files carry a
local Lean 4.35.0 notice. The [source port record](../../research/notes/T18-source-map.md)
lists compatibility changes and compares the source’s finite records
and prefix rates with the local definitions.
