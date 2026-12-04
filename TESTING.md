# Donut Manager 2.2 — simulation display update

- Node.js v22.16.0: 13/13 automated tests passed (12 existing tests plus a new simulation reference regression test).
- The new test verifies DonutSMP reference of 7 chunks, independent actual telemetry of 4 or 7, unreported telemetry, host changes, and no reference for unrelated servers.
- Browser JavaScript syntax check passed. The revised display has not been retested in a live browser or on a live Minecraft server.
- The 7-chunk reference is user-supplied, not an independently verified server setting. It cannot change server-side simulation distance.
- Full-screen chat, black theme, launch scripts and private account data format are unchanged from 2.1.

## Previous release testing (2.1)

# Donut Manager 2.1 — UI revision tests

- All 12 existing automated Node tests passed again on this revision. Backend source and launchers unchanged.
- Chromium with mocked HTTP responses: 320 × 640, 390 × 844 and 1280 × 900 viewports passed dashboard overflow checks, coordinate removal, server-reported simulation distance display, chat opening, composer visibility, scroll retention through polling, jump-to-latest, message submission and closing.
- Browser-rendered mobile dashboard and chat screenshots visually reviewed. Mock tests do not verify real Minecraft chat or physical Android keyboard behavior.
- The following 2.0 testing report is retained for backend and deployment context; its earlier browser limitation is superseded by the mocked Chromium UI tests above.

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
