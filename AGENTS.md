# Clash.Meta maintenance

This is the Go kernel for huarunwin/Clash-Neo. Keep the repository and downstream distribution named Clash.Meta.
Keep the Go module path github.com/metacubex/mihomo for import compatibility. Follow the upstream license and naming
notice. Preserve upstream authorship. Use the configured huarunwin Git identity for new work, including automation.

## Upstream and patches

- Check the latest stable release at https://github.com/MetaCubeX/mihomo/releases/latest. Fetch its exact tag from
  MetaCubeX/mihomo and compare the commit to the release. Keep Alpha and prereleases out of the stable build.
- Start each update in a clean worktree at that official tag. Record the tag and full commit in neo/upstream.
  Meta mirrors the verified official commit. The historical FlClash branch is provenance only. Never pull it as
  an ongoing upstream. UI changes belong in Clash-Neo.
- Review neo/patches in order. Check what upstream has absorbed, including partial fixes and changed interfaces.
  Remove redundant entries and test the upstream replacement. Replay the remaining commits individually with
  git cherry-pick --no-commit, review each diff, then commit the adapted code. Keep only necessary integration
  hooks and fixes with regression coverage. Prefer the client adapter when it can own the behavior.
- Keep the original full commit ID for a clean replay. For a changed or new patch, commit its code separately
  and record that commit ID and purpose in neo/patches in the next commit. Keep the original source in its message.
  Leave the neo/ directory for maintenance metadata and verification only.
- Keep the stable tag on the first-parent path. Retain the previous public neo tip as a merge parent after
  reviewing the reconstructed tree. Do not import discarded patches again. Fast-forward neo without a force push.
  Never rewrite published history or tag an upstream release as our own.

## Verification and handoff

Use a full checkout including tags and the patch history. Run ./neo/verify.sh on the committed candidate.
It rebuilds the expected source in a temporary Git index and compares it with HEAD. Review the delta against
the official tag, run git diff --check and the Go tests in README.md, plus tests for changed packages.
Build the candidate with the client's Go adapter and check Android and desktop bindings. Fix regressions
before advancing the client's submodule. The final pinned commit must be reachable on huarunwin/Clash.Meta.
Update core/Clash.Meta, build_config.yaml, Go dependencies, schema checks and user-facing settings together
in the client. Record the stable version, patch changes, test results and untested platforms.
