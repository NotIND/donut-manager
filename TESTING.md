# Testing report — 2.0.0 source release

## Passed in the build environment

- Node.js v22.16.0, built-in test runner: **12 passed, 0 failed**.
- Actual loopback HTTP and HTTPS endpoints (self-signed TLS generated for the test): static files, state API, required dashboard request header, host/origin rejection, HTTP Basic authentication, mutation validation, proxy credential redaction.
- Simulated Mineflayer clients: independent numeric view distance, live settings dispatch, persistence, server simulation/view distance packet telemetry, reconnect after transport loss, no retry after server kick, cancelling reconnects, sneak, rename, separate chat history, sign-in code handling, proxy denial without direct fallback.
- Account store: invalid/corrupt JSON is not silently overwritten; validation rejects invalid input.
- `node --check` passed on application, browser JavaScript, scripts and tests.
- `bash -n` passed on Linux/Termux launchers and systemd helper.

## Not verified

- GitHub source was inspected through its public web pages and raw source files. Full `git clone` failed due to DNS/network restrictions in the build environment. This is a clean rewrite using that repository's architecture and pinned Mineflayer revision, not an exact patch applied to the original clone. Old API routes and Socket.IO are replaced by the new matching dashboard and HTTP polling backend.
- `npm view` could not reach the npm registry (DNS EAI_AGAIN), so full dependency installation, a generated lockfile and real Mineflayer/SOCKS connection tests are unavailable. `npm test` does not require these external dependencies because clients and proxy failures are simulated. A successful test run does not establish live Minecraft compatibility.
- A Chromium browser smoke test was attempted but navigation to the local test server returned `ERR_BLOCKED_BY_ADMINISTRATOR`. Visual layout and browser interactions have not been verified in a rendered browser.
- Real Microsoft device sign-in, real Minecraft servers, live SOCKS5 authentication, Windows/Termux installation, Ubuntu provisioning, systemd service installation, and long-duration operation on target devices were not tested. The build did not contact a Minecraft server or use an account or VPN credential.
- No production security audit or load test has been performed. Limit public access to trusted clients and verify the TLS fingerprint.

## Re-run

Use Node 22+ and OpenSSL on a local development system:

```bash
npm test
```

To validate an installation, follow README.md, then test with one licensed account on an authorized server before starting multiple profiles. Verify saved view distance after a restart, actual server-reported distances, sign-in, chat, and stop/reconnect behavior. Report dependency or protocol failures from your target host; redact private credentials and device codes.
