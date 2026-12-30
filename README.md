# VIPT-GTA6 (`v0.4.0`) — Path-Traced Global Illumination & Shadows (VODKA Fork)

**VIPT-GTA6** (`noasden/VIPT` **v0.4.0**) replaces stock console raster lighting with real-time **HLSL Path Tracing** across **VODKA `0.9.2`**, **vodka-continued `1.1.3`**, **Tequila `0.8.2`**, and **larp-more-better `0.9.1`** — integrating ReSTIR GI, path guiding, world light caching, path-traced shadows, and NVIDIA DLSS Ray Reconstruction.

<img width="1200" height="633" alt="image" src="https://github.com/user-attachments/assets/70c47779-ab3e-46d1-bfb1-d5d6bc634b53" />

<img width="708" height="398" alt="image" src="https://github.com/user-attachments/assets/30ef6174-1f91-4a59-8dab-366b3bef694b" />

<img width="708" height="394" alt="image" src="https://github.com/user-attachments/assets/f7c4dae4-dd59-4fc3-8010-e3a679fe473d" />

## Path-Traced GI, Shadows & Ray Reconstruction

- **Standalone Drop-In (`v0.4.0`)**: Installs cleanly into your existing VODKA / vodka-continued build folder via `Install VIPT.cmd` without bundling any proprietary game files or custom launchers.
- **Multi-Bounce ReSTIR & Night Stability**: Computes up to 8 diffuse/specular light bounces across neon signs, streetlamps, water, and glass with stabilized night-wall light caching.
- **RTX 8 GB+ & F10 Settings**: Requires an NVIDIA RTX GPU (8 GB+ VRAM) with DLSS Super Resolution and Ray Reconstruction toggled ON in the `F10` graphics overlay.

<img width="1600" height="900" alt="image" src="https://github.com/user-attachments/assets/144ba236-aa07-47a2-a472-13aa38d7c3e5" />

## PowerShell RTX Preflight Audit

```powershell
powershell -NoProfile -File scripts/Test-ViptReadiness.ps1 -TargetBuild VODKA-0.9.2 -Bounces 4 -VramGb 12
```

<img width="2048" height="1152" alt="image" src="https://github.com/user-attachments/assets/58f3f623-2a11-4c64-acd1-48770b243d84" />
