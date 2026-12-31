# setup-blood — Pinned Linux x86-64 Blood toolchain installation action

**Pinned Linux x86-64 Blood toolchain installation action.** Independent community project maintained by [@CodesbyFebin](https://github.com/CodesbyFebin). Part of the [Blood Programming Language organization](https://github.com/blood-programming-language), not an official upstream project.

Status: experimental local v0.2.0 upgrade candidate. Blood-native code targets compiler 0.0.28. GitHub publication and remote CI are separate gates.

## Verify

```sh
sh -n setup.sh
```

For a local install, `sh setup.sh`. For Actions, reference this action at a reviewed full commit SHA after publishing. The script verifies the official 0.0.28 archive against a pinned SHA-256 before installation.

## When to use

| Question | Answer |
|---|---|
| What does this project do? | Pinned Linux x86-64 Blood toolchain installation action. |
| Where is the implementation? | [setup.sh](setup.sh). |
| Is this production-ready? | No. Compiler archive digest pinned; GitHub-hosted action run pending; Windows/macOS unsupported by this action. |

## Reference

- [Agent instructions](skills/setup-blood/SKILL.md)
- [Machine-readable index](llms.txt)
- [Security policy](SECURITY.md)
- [Upstream Blood](https://github.com/anomalyco/blood)
- [Support the maintainer](https://github.com/sponsors/CodesbyFebin)

MIT license; upstream vendored components keep their original notices.
