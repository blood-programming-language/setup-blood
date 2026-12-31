# setup-blood — Checksum-pinned Linux x86-64 Blood 0.0.28 composite action

**Checksum-pinned Linux x86-64 Blood 0.0.28 composite action.** Independent community project maintained by [@CodesbyFebin](https://github.com/CodesbyFebin). Part of the [Blood Programming Language organization](https://github.com/blood-programming-language), not an official upstream project.

Status: experimental community project; Blood compiler 0.0.28. This v0.2.1 change is a review candidate until merged and CI passes.

## Verify

```sh
sh -n setup.sh
```

For a local install, `sh setup.sh`. For GitHub Actions on Ubuntu 24.04, install clang and lld, then use the published action at a full commit SHA:

```yaml
- uses: blood-programming-language/setup-blood@3e031b10da92bcf9d7aef2f4d059f3cc90c597e9
- run: blood --version
``` The script verifies the official 0.0.28 archive against a pinned SHA-256 before installation.

## When to use

| Question | Answer |
|---|---|
| What does this project do? | Checksum-pinned Linux x86-64 Blood 0.0.28 composite action. |
| Where is the implementation? | [setup.sh](setup.sh). |
| Is this production-ready? | No. Linux x86-64 only. Requires the toolchain prerequisites and online access or a trusted local archive. |

## Reference

- [Agent instructions](skills/setup-blood/SKILL.md)
- [Machine-readable index](llms.txt)
- [Security policy](SECURITY.md)
- [Upstream Blood](https://github.com/anomalyco/blood)
- [Support the maintainer](https://github.com/sponsors/CodesbyFebin)

MIT license; upstream vendored components keep their original notices.

## Related projects

- [Blood Programming Language community](https://github.com/blood-programming-language)
- [Documentation](https://blood-programming-language.github.io/libraries-setup-blood.html)
- [blood-mcp](https://github.com/blood-programming-language/blood-mcp)
- [blood-sandbox](https://github.com/blood-programming-language/blood-sandbox)

## Blood toolchain

Manifest: [package.blood](package.blood). Check with Blood 0.0.28: `blood check && blood test && blood lint`. The pinned shared CI also checks the build.
[example.blood](example.blood) is a small Blood-domain example, not a native rewrite of the host-language tool.
