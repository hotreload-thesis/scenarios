<!--
SPDX-License-Identifier: MIT
Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
Licensed under the MIT License. See the LICENSE file at the repository root.
-->

# aurora_engine — large layered-engine invalidation scenario

A deliberately large, realistically-structured shader codebase used to
exercise the dependency-graph invalidation strategies. It is the case
where **DAG+BFS wins**: editing one private detail file touches exactly
one root shader out of 258.

## Structure

```
aurora_engine/
  demo.vert / demo.frag   renderable "hero" shader (procedurally-lit body).
                          demo.frag #includes lib/_engine.glsl, which pulls
                          in EVERY module under lib/ — so launching the demo
                          compiles the whole engine library. demo.vert pulls
                          in lib/geometry/*.
  lib/                    engine shader library. A deep #include DAG:
                            core/        constants, math, complex, quaternion,
                                         coordinate, packing, sampling
                            noise/       hash, gradient, value, perlin, simplex,
                                         worley, fbm, domain_warp, curl
                            color/       spaces, blackbody, palette, tonemap,
                                         grading, dither
                            brdf/        fresnel, distribution, geometry, diffuse,
                                         specular, sheen, clearcoat, iridescence,
                                         subsurface, material
                            lighting/    attenuation, shadow, punctual, area, ibl,
                                         ssao, ssr, gi
                            atmosphere/  phase, density, transmittance,
                                         multiscatter, sky, clouds, aurora, stars
                            sdf/         primitives, ops, repetition, deform,
                                         fractals, raymarch
                            volumetric/  extinction, fog, godrays, media
                            post/        bloom, dof, motion_blur, chromatic, grain,
                                         vignette, lens, composite
                            camera/      lens_model, orbit
                            geometry/    transforms, displacement, wave
                            scene/       material_library, terrain, atmosphere_pass,
                                         lighting_pass, post_pass, render
                          _engine.glsl includes them all.
  materials/              256 material-permutation root shaders, grouped
                          into 16 "families" of 16. Each material:
                            materials/mat_<id>.frag
                              └─ families/<fam>/<mNNN>/material.glsl
                                   ├─ families/<fam>/base.glsl   (shared by the family)
                                   │    └─ lib/brdf, lib/noise, lib/color slice
                                   └─ <mNNN>/detail_surface.glsl
                                        └─ <mNNN>/detail_micro.glsl  ← private leaf
                          Each mat_*.frag also pulls a small lib/lighting + lib/color slice.
  change.txt              -> materials/families/obsidian/m000/detail_micro.glsl
```

Roots seen by the benchmark (`.vert`/`.frag`, recursive): **258**
(`demo.vert`, `demo.frag`, and `mat_000.frag` .. `mat_255.frag`).
Total files: ~1123.

## Why DAG+BFS wins here

`change.txt` points at `families/obsidian/m000/detail_micro.glsl` — a private
leaf. Its reverse cone is just

    detail_micro.glsl  ←  detail_surface.glsl  ←  material.glsl  ←  mat_000.frag

so **DAG+BFS** does a 4-node reverse BFS and returns `{mat_000.frag}` —
`affected = 1`, i.e. one pipeline rebuild.

**Naive** ignores the change and returns every root — `affected = 258`,
i.e. 258 pipeline rebuilds (≈ 258×`vkCreateGraphicsPipelines`).

**Hash** re-reads every root's include cone from disk on every event — by far
the slowest decision here (hundreds of files × open/read), `affected = 0` in
steady state.

Other instructive edits (not the default):
- `families/obsidian/base.glsl` → DAG+BFS `affected = 16` (one family), Naive `258`.
- `lib/brdf/material.glsl`     → DAG+BFS `affected` = everything that uses the BRDF
  (the demo + every material) — here DAG+BFS and Naive converge, which is the
  honest "wide blast radius" case.

## Regenerating

`python3 generate.py` (idempotent). Tune `FAMILIES` / `MEMBERS` at the top of
the script to scale the scenario up or down.
