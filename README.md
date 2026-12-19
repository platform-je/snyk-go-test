# snyk-go-test

Repo de prueba en Go para los checks de seguridad de Snyk. **No usar en producción**: las versiones son antiguas a propósito.

- `go.mod` fija `gin` 1.6.0, con vulnerabilidades conocidas (Snyk Open Source).
- `Dockerfile` tiene dos etapas; la final usa `gcr.io/distroless/static-debian12` como imagen base (Snyk Container).
