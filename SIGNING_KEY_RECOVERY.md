# Android app-signing key status and replacement plan

## Decision

The app is for the user's personal use. The user has approved creating a **new permanent signing key** because the previous key may no longer be available. The user accepts uninstalling the old sideloaded installation before installing an APK signed with the new key.

## Important consequences

- A new signing key does not match the certificate of the old installation. Android will reject an in-place update signed with the new key.
- Back up all `.vdt` projects and exported artwork before uninstalling. Uninstalling removes app-private data.
- Keep the same application ID: `com.topz.vecdraw`.
- Use the new keystore for every future release. Do not generate a different key for each version.

## Create the keystore locally

Run this on a trusted computer with a JDK installed. Do not run it in a public repository checkout and do not upload the resulting file to GitHub.

```bash
keytool -genkeypair -v \
  -keystore vecdraw-release.jks \
  -alias vecdraw-release \
  -keyalg RSA -keysize 4096 \
  -validity 10000
```

Choose strong, unique passwords when prompted. Do not paste passwords or private key material into ChatGPT, source files, workflow YAML, or logs. Store the `.jks` file and its credentials securely, with at least one separate backup.

Record the certificate fingerprint for future identity checks:

```bash
keytool -list -v -keystore vecdraw-release.jks -alias vecdraw-release
```

Keep the SHA-256 fingerprint in a private password manager or other secure record. The keystore itself must remain private.

## Local Gradle release signing

The app's Gradle configuration reads these environment variables:

- `VEC_DRAW_STORE_FILE` — absolute path to `vecdraw-release.jks`
- `VEC_DRAW_STORE_PASSWORD` — keystore password
- `VEC_DRAW_KEY_ALIAS` — `vecdraw-release` (or the alias actually chosen)
- `VEC_DRAW_KEY_PASSWORD` — private-key password

Then run:

```bash
gradle :app:assembleRelease
```

Verify the produced APK with Android SDK Build Tools:

```bash
apksigner verify --verbose --print-certs app/build/outputs/apk/release/app-release.apk
```

The exact output filename can vary with Android Gradle Plugin configuration. Verify the actual APK path produced by the build.

## GitHub Actions Secrets

For GitHub Actions, add repository or environment Secrets with these names:

- `VEC_DRAW_KEYSTORE_BASE64` — base64 encoding of the `.jks` file
- `VEC_DRAW_STORE_PASSWORD`
- `VEC_DRAW_KEY_ALIAS`
- `VEC_DRAW_KEY_PASSWORD`

Create the base64 value locally, for example:

```bash
base64 -w 0 vecdraw-release.jks
```

On macOS, use `base64 < vecdraw-release.jks` (line wrapping may occur). Paste the resulting encoded value directly into the GitHub Secret field. Never commit it to the repository. GitHub does not reveal a saved secret value later; keep a secure local record.

The CI workflow should decode the secret to a temporary runner file, expose only the required environment variables to the Gradle release task, and remove the temporary file even if the build fails. Debug CI builds should remain available when release secrets have not yet been configured. Release signing must be reported as skipped if the required secrets are absent.

## Backup and installation

1. Export/copy all important Vec.Draw documents and artwork from the old installation.
2. Generate the new keystore once and create a secure backup.
3. Configure local signing or GitHub Actions Secrets.
4. Build and verify a release APK signed with the new certificate.
5. Uninstall the old Vec.Draw installation only after confirming backups.
6. Install the new signed APK and test opening/importing saved project files.
7. Preserve this same keystore for all later updates.

## Security rules

- Never commit `.jks`, `.keystore`, `.p12`, passwords, base64 keystore data, or private keys.
- Never include the keystore in project ZIP backups or GitHub artifacts.
- Do not send passwords or keystore bytes in chat.
- If the new keystore is lost, later APKs signed with a replacement key will again require uninstalling the current sideloaded app.

## Current CI automation

The CI workflow keeps the debug build available and conditionally creates a signed release APK when all four signing secrets are configured. It decodes the keystore only into the temporary GitHub runner directory, verifies the APK signature, uploads the signed APK as an artifact, and removes the temporary keystore afterward. See `scripts/README-SIGNING.md`.
