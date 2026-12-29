# Next Update Notes

## Update 14 — CI reliability
- Debug and Signed Release APK outputs are built separately.
- CI attempts independent build stages and always uploads a diagnostic artifact.
- Full logs, test reports, environment data, and certificate fingerprint are retained.
- Release signing uses the permanent GitHub Secrets; private signing material is not packaged.
