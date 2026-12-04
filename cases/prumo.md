# Prumo · One BIM object, multiple views

**Problem.** A beam drawn in plan, section and 3D should still be the same object. Opening the model in another interface should not change its identity, units or revision.

**My role.** I defined the domain requirement and the acceptance boundary. A view is not the engineering model, and navigation must not create a model revision. AI coding agents contributed to implementation under those contracts.

**Design.** The Rust desktop interface and local Model Context Protocol (MCP) server share the model command and validation service. The Rust/WebAssembly viewer opens a read-only export. A beam has a persistent UUID. The views share selection without writing to the model.

## Inspect the evidence

[Source repository](https://github.com/tjsasakifln/prumo) · [Verification notes and reproduction commands](https://github.com/tjsasakifln/prumo/blob/main/docs/evidencias/PRU-011.md) · [Recorded CI run](https://github.com/tjsasakifln/prumo/actions/runs/46224255087)

1. Look for **Viga superior** (“upper beam”) in the plan, section and 3D panels in the native capture below. The highlight follows one object across all three views.
2. Open the [browser capture](assets/prumo-browser.png). The same beam is selected with the same UUID. The browser suite compared the imported snapshot against the native capture's snapshot.
3. The verification notes show how to run the fixture and repeat the checks. The images are from the 29 November 2026 GitHub Actions run at commit [`8c4ac9e`](https://github.com/tjsasakifln/prumo/commit/8c4ac9e8f41f22ed23b3375284130088dede4f6f), not design mockups.

![Prumo desktop fixture showing the upper beam highlighted in the plan, section and 3D panels](assets/prumo-native.png)

**Scope.** This demonstrates model identity and navigation using a synthetic fixture. It does not demonstrate structural analysis, structural design checks or drawing issuance. Prumo is in development.

[Back to profile](../README.md)
