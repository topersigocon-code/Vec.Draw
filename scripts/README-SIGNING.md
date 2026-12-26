# Vec.Draw release signing setup

1. On a trusted computer with a JDK, run `scripts/create-release-keystore.sh`.
2. Choose strong, unique passwords when `keytool` prompts. Keep the `.jks` and passwords outside the repository and make a separate secure backup.
3. Record the SHA-256 certificate fingerprint privately.
4. Add these repository Actions Secrets in GitHub Settings → Secrets and variables → Actions:
   - `VEC_DRAW_KEYSTORE_BASE64`: base64-encoded contents of the `.jks`
   - `VEC_DRAW_STORE_PASSWORD`
   - `VEC_DRAW_KEY_ALIAS` (normally `vecdraw-release`)
   - `VEC_DRAW_KEY_PASSWORD`
5. On Linux, create the base64 value with `base64 -w 0 vecdraw-release.jks`. On macOS use `base64 < vecdraw-release.jks`.
6. Run the Android CI workflow manually. It always builds a debug APK; when all four secrets exist, it also builds and verifies a signed release APK.

Do not paste credentials into chat, source files, workflow files, commits, or CI logs. Do not include the keystore in ZIP backups or artifacts. If the key is lost, later APKs signed with a replacement key will require another uninstall/reinstall for this personal sideloaded app.
