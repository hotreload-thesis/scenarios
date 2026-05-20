#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
# Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
#
# Licensed under the MIT License. You are free to use, copy, modify, and
# distribute this file. See the LICENSE file at the repository root.

"""Generator for the `aurora_engine` invalidation-benchmark scenario.

This scenario is built to be (a) *very large*, (b) *realistically layered*
like a real engine shader codebase, and (c) the case where the DAG+BFS
invalidation strategy clearly wins over Naive.

Layout it produces (run this script to (re)materialize it)::

    aurora_engine/
      demo.vert / demo.frag       the renderable "hero" shader: a procedurally
                                  lit planet. demo.frag #includes lib/_engine.glsl,
                                  which transitively pulls in the WHOLE library —
                                  so launching the demo compiles every lib file.
      lib/                        engine-style shader library. A deep #include DAG:
                                  core  ->  noise / color  ->  brdf
                                        ->  lighting / atmosphere / sdf / volumetric
                                        ->  post / camera / scene
                                  _engine.glsl includes every module.
      materials/                  N material-permutation root shaders, grouped into
                                  "families". Each material inherits its family base
                                  (families/<fam>/base.glsl) and owns a private
                                  detail chain (m<id>/material.glsl -> detail_surface
                                  -> detail_micro). They reuse a slice of lib/, so the
                                  whole thing is one connected dependency graph.
      change.txt                  -> a private detail leaf of ONE material.
                                  Reverse cone = {detail_micro, detail_surface,
                                  material, mat_000.frag} -> DAG+BFS marks 1 root.
                                  Naive marks all N+2 roots; Hash re-reads everything.

Why this is the DAG+BFS win: editing `materials/families/<fam0>/m000/detail_micro.glsl`
touches exactly one root out of hundreds. DAG+BFS does a tiny reverse-BFS and
returns {mat_000.frag}; Naive returns every root (each = one pipeline rebuild).

The script is idempotent: it wipes everything in this directory except itself
and rebuilds. Tune FAMILIES / MEMBERS below to make it bigger/smaller.
"""

import os
import shutil
import textwrap

HERE = os.path.dirname(os.path.abspath(__file__))

FAMILIES = 16
MEMBERS  = 16

FAMILY_NAMES = [
    "obsidian", "marble", "copper", "jade", "quartz", "basalt", "amber", "cobalt",
    "ivory", "garnet", "slate", "malachite", "onyx", "pearl", "topaz", "granite",
    "opal", "bronze", "lazurite", "cinnabar", "gypsum", "peridot", "hematite",
    "moonstone", "azurite", "sandstone",
][:FAMILIES]


def guard_for(relpath):
    base = relpath.replace("/", "_").replace(".", "_").replace("-", "_").upper()
    return base + "_"


# ---------------------------------------------------------------------------
# MIT license header prepended to every generated file. Keep this in sync with
# the repository LICENSE file.

_GLSL_LICENSE = [
    "// SPDX-License-Identifier: MIT",
    "// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>",
    "//",
    "// Licensed under the MIT License. You are free to use, copy, modify, and",
    "// distribute this file. See the LICENSE file at the repository root.",
]

_MD_LICENSE = [
    "<!--",
    "SPDX-License-Identifier: MIT",
    "Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>",
    "Licensed under the MIT License. See the LICENSE file at the repository root.",
    "-->",
]


def inject_license(relpath, text):
    """Prepend the MIT license header. For shaders the header goes right after
    the `#version` directive (which must stay first); for `.glsl` modules and
    `.md` files it goes at the very top. Other file types are left untouched."""
    ext = os.path.splitext(relpath)[1]
    lines = text.split("\n")
    if ext == ".md":
        sep = [] if (lines and lines[0] == "") else [""]
        return "\n".join(_MD_LICENSE + sep + lines)
    if ext not in (".glsl", ".frag", ".vert"):
        return text
    first = next((i for i, ln in enumerate(lines) if ln.strip()), None)
    if first is not None and lines[first].lstrip().startswith("#version"):
        rest = lines[first + 1:]
        sep = [] if (rest and rest[0] == "") else [""]
        return "\n".join(lines[:first + 1] + _GLSL_LICENSE + sep + rest)
    sep = [] if (lines and lines[0] == "") else [""]
    return "\n".join(_GLSL_LICENSE + sep + lines)


def write_file(relpath, text):
    full = os.path.join(HERE, relpath)
    text = inject_license(relpath, text)
    os.makedirs(os.path.dirname(full), exist_ok=True)
    with open(full, "w") as f:
        f.write(text if text.endswith("\n") else text + "\n")


def glsl_module(relpath, includes, body, header=""):
    """A header-guarded .glsl module. `includes` are paths relative to this file."""
    g = guard_for(relpath)
    lines = []
    if header:
        for ln in header.strip("\n").splitlines():
            lines.append("// " + ln if ln else "//")
        lines.append("")
    lines.append("#ifndef " + g)
    lines.append("#define " + g)
    lines.append("")
    for inc in includes:
        lines.append('#include "{}"'.format(inc))
    if includes:
        lines.append("")
    lines.append(textwrap.dedent(body).strip("\n"))
    lines.append("")
    lines.append("#endif // " + g)
    return "\n".join(lines) + "\n"


# ---------------------------------------------------------------------------
# The engine library.  Each entry: (relpath, [includes], header, body).
# `includes` follow "include what you use": every module includes the module
# that defines every function it calls, so the flattened preprocessor output
# is always a valid topological order regardless of _engine.glsl's listing.

LIB = []


def lib(relpath, includes, header, body):
    LIB.append((relpath, includes, header, body))


lib("core/constants.glsl", [], "Fundamental constants shared by the whole library.", r"""
const float CORE_PI       = 3.14159265358979;
const float CORE_TAU      = 6.28318530717959;
const float CORE_HALF_PI  = 1.57079632679490;
const float CORE_INV_PI   = 0.31830988618379;
const float CORE_PHI      = 1.61803398874989;
const float CORE_SQRT2    = 1.41421356237310;
const float CORE_EPS      = 1.0e-4;
const float CORE_HUGE     = 1.0e9;
""")

lib("core/math.glsl", ["constants.glsl"],
    "Small scalar / vector helpers used everywhere.", r"""
float core_saturate(float x) { return clamp(x, 0.0, 1.0); }
vec2  core_saturate(vec2  v) { return clamp(v, 0.0, 1.0); }
vec3  core_saturate(vec3  v) { return clamp(v, 0.0, 1.0); }
float core_remap(float x, float a, float b, float c, float d) {
    return c + (d - c) * (x - a) / (b - a);
}
float core_pow5(float x) { float x2 = x * x; return x2 * x2 * x; }
float core_max3(vec3 v)  { return max(v.x, max(v.y, v.z)); }
float core_min3(vec3 v)  { return min(v.x, min(v.y, v.z)); }
float core_luminance(vec3 c) { return dot(c, vec3(0.2126, 0.7152, 0.0722)); }
mat2  core_rot2(float a) { float s = sin(a), c = cos(a); return mat2(c, -s, s, c); }
vec3  core_safe_normalize(vec3 v) {
    float l = length(v);
    return l > CORE_EPS ? v / l : vec3(0.0, 0.0, 1.0);
}
float core_smooth_min(float a, float b, float k) {
    float h = core_saturate(0.5 + 0.5 * (b - a) / max(k, CORE_EPS));
    return mix(b, a, h) - k * h * (1.0 - h);
}
""")

lib("core/complex.glsl", ["constants.glsl"],
    "Complex-number arithmetic (used by the fractal SDFs).", r"""
vec2 core_cmul(vec2 a, vec2 b) { return vec2(a.x * b.x - a.y * b.y, a.x * b.y + a.y * b.x); }
vec2 core_cdiv(vec2 a, vec2 b) {
    float d = max(dot(b, b), CORE_EPS);
    return vec2(dot(a, b), a.y * b.x - a.x * b.y) / d;
}
vec2 core_cexp(vec2 z) { return exp(z.x) * vec2(cos(z.y), sin(z.y)); }
vec2 core_clog(vec2 z) { return vec2(log(max(length(z), CORE_EPS)), atan(z.y, z.x)); }
vec2 core_cpow(vec2 z, float n) {
    float r = pow(max(length(z), CORE_EPS), n);
    float a = atan(z.y, z.x) * n;
    return r * vec2(cos(a), sin(a));
}
""")

lib("core/quaternion.glsl", ["math.glsl"],
    "Unit-quaternion rotations.", r"""
vec4 core_quat_axis_angle(vec3 axis, float angle) {
    float h = 0.5 * angle;
    return vec4(core_safe_normalize(axis) * sin(h), cos(h));
}
vec4 core_quat_mul(vec4 a, vec4 b) {
    return vec4(a.w * b.xyz + b.w * a.xyz + cross(a.xyz, b.xyz),
                a.w * b.w - dot(a.xyz, b.xyz));
}
vec3 core_quat_rotate(vec4 q, vec3 v) {
    return v + 2.0 * cross(q.xyz, cross(q.xyz, v) + q.w * v);
}
""")

lib("core/coordinate.glsl", ["math.glsl", "constants.glsl"],
    "Coordinate-system conversions (equirect / spherical).", r"""
vec2 core_dir_to_equirect(vec3 d) {
    return vec2(atan(d.z, d.x) * CORE_INV_PI * 0.5 + 0.5,
                acos(clamp(d.y, -1.0, 1.0)) * CORE_INV_PI);
}
vec3 core_equirect_to_dir(vec2 uv) {
    float phi   = (uv.x * 2.0 - 1.0) * CORE_PI;
    float theta = uv.y * CORE_PI;
    float st = sin(theta);
    return vec3(st * cos(phi), cos(theta), st * sin(phi));
}
vec3 core_to_spherical(vec3 p) {
    float r = length(p);
    return vec3(r, acos(clamp(p.y / max(r, CORE_EPS), -1.0, 1.0)), atan(p.z, p.x));
}
""")

lib("core/packing.glsl", ["math.glsl"],
    "Octahedral normal packing (used by the shadow stand-in).", r"""
vec2 core_pack_normal_oct(vec3 n) {
    n /= (abs(n.x) + abs(n.y) + abs(n.z));
    vec2 e = n.z >= 0.0 ? n.xy
           : (1.0 - abs(n.yx)) * vec2(n.x >= 0.0 ? 1.0 : -1.0,
                                      n.y >= 0.0 ? 1.0 : -1.0);
    return e * 0.5 + 0.5;
}
vec3 core_unpack_normal_oct(vec2 e) {
    e = e * 2.0 - 1.0;
    vec3 n = vec3(e.xy, 1.0 - abs(e.x) - abs(e.y));
    float t = core_saturate(-n.z);
    n.xy += vec2(n.x >= 0.0 ? -t : t, n.y >= 0.0 ? -t : t);
    return core_safe_normalize(n);
}
""")

lib("core/sampling.glsl", ["math.glsl", "constants.glsl"],
    "Low-discrepancy sampling helpers (Hammersley / concentric disk).", r"""
float core_radical_inverse_vdc(uint bits) {
    bits = (bits << 16u) | (bits >> 16u);
    bits = ((bits & 0x55555555u) << 1u) | ((bits & 0xAAAAAAAAu) >> 1u);
    bits = ((bits & 0x33333333u) << 2u) | ((bits & 0xCCCCCCCCu) >> 2u);
    bits = ((bits & 0x0F0F0F0Fu) << 4u) | ((bits & 0xF0F0F0F0u) >> 4u);
    bits = ((bits & 0x00FF00FFu) << 8u) | ((bits & 0xFF00FF00u) >> 8u);
    return float(bits) * 2.3283064365386963e-10;
}
vec2 core_hammersley(uint i, uint n) {
    return vec2(float(i) / float(max(n, 1u)), core_radical_inverse_vdc(i));
}
vec2 core_concentric_disk(vec2 u) {
    vec2 o = 2.0 * u - 1.0;
    if (o.x == 0.0 && o.y == 0.0) return vec2(0.0);
    float r, phi;
    if (abs(o.x) > abs(o.y)) { r = o.x; phi = CORE_PI * 0.25 * (o.y / o.x); }
    else                     { r = o.y; phi = CORE_HALF_PI - CORE_PI * 0.25 * (o.x / o.y); }
    return r * vec2(cos(phi), sin(phi));
}
vec3 core_cosine_hemisphere(vec2 u) {
    vec2 d = core_concentric_disk(u);
    return vec3(d, sqrt(max(0.0, 1.0 - dot(d, d))));
}
""")

# --- noise ------------------------------------------------------------------

lib("noise/hash.glsl", ["../core/math.glsl"],
    "Cheap hash functions (Dave Hoskins style). Output in [0,1].", r"""
float nz_hash11(float p) { p = fract(p * 0.1031); p *= p + 33.33; p *= p + p; return fract(p); }
float nz_hash21(vec2 p)  { vec3 q = fract(p.xyx * 0.1031); q += dot(q, q.yzx + 33.33); return fract((q.x + q.y) * q.z); }
float nz_hash31(vec3 p)  { p = fract(p * 0.1031); p += dot(p, p.zyx + 31.32); return fract((p.x + p.y) * p.z); }
vec2  nz_hash22(vec2 p)  { vec3 q = fract(p.xyx * vec3(0.1031, 0.1030, 0.0973)); q += dot(q, q.yzx + 33.33); return fract((q.xx + q.yz) * q.zy); }
vec3  nz_hash33(vec3 p)  { p = fract(p * vec3(0.1031, 0.1030, 0.0973)); p += dot(p, p.yxz + 33.33); return fract((p.xxy + p.yxx) * p.zyx); }
""")

lib("noise/gradient.glsl", ["hash.glsl"],
    "Random gradient vectors for gradient noise.", r"""
vec2 nz_grad2(vec2 i) { return normalize(nz_hash22(i) * 2.0 - 1.0); }
vec3 nz_grad3(vec3 i) { return normalize(nz_hash33(i) * 2.0 - 1.0); }
""")

lib("noise/value.glsl", ["hash.glsl", "../core/math.glsl"],
    "Bilinear / trilinear value noise. Output ~[-1,1].", r"""
float nz_value2(vec2 p) {
    vec2 i = floor(p), f = fract(p);
    vec2 u = f * f * (3.0 - 2.0 * f);
    float a = nz_hash21(i),               b = nz_hash21(i + vec2(1, 0));
    float c = nz_hash21(i + vec2(0, 1)),  d = nz_hash21(i + vec2(1, 1));
    return mix(mix(a, b, u.x), mix(c, d, u.x), u.y) * 2.0 - 1.0;
}
float nz_value3(vec3 p) {
    vec3 i = floor(p), f = fract(p);
    vec3 u = f * f * (3.0 - 2.0 * f);
    float n000 = nz_hash31(i),               n100 = nz_hash31(i + vec3(1, 0, 0));
    float n010 = nz_hash31(i + vec3(0, 1, 0)), n110 = nz_hash31(i + vec3(1, 1, 0));
    float n001 = nz_hash31(i + vec3(0, 0, 1)), n101 = nz_hash31(i + vec3(1, 0, 1));
    float n011 = nz_hash31(i + vec3(0, 1, 1)), n111 = nz_hash31(i + vec3(1, 1, 1));
    return mix(mix(mix(n000, n100, u.x), mix(n010, n110, u.x), u.y),
               mix(mix(n001, n101, u.x), mix(n011, n111, u.x), u.y), u.z) * 2.0 - 1.0;
}
""")

lib("noise/perlin.glsl", ["gradient.glsl", "../core/math.glsl"],
    "Gradient (Perlin) noise on the hashed gradient grid. Output ~[-1,1].", r"""
float nz_perlin2(vec2 p) {
    vec2 i = floor(p), f = fract(p);
    vec2 u = f * f * f * (f * (f * 6.0 - 15.0) + 10.0);
    float a = dot(nz_grad2(i + vec2(0, 0)), f - vec2(0, 0));
    float b = dot(nz_grad2(i + vec2(1, 0)), f - vec2(1, 0));
    float c = dot(nz_grad2(i + vec2(0, 1)), f - vec2(0, 1));
    float d = dot(nz_grad2(i + vec2(1, 1)), f - vec2(1, 1));
    return mix(mix(a, b, u.x), mix(c, d, u.x), u.y) * CORE_SQRT2;
}
float nz_perlin3(vec3 p) {
    vec3 i = floor(p), f = fract(p);
    vec3 u = f * f * f * (f * (f * 6.0 - 15.0) + 10.0);
    float n = mix(
        mix(mix(dot(nz_grad3(i + vec3(0,0,0)), f - vec3(0,0,0)),
                dot(nz_grad3(i + vec3(1,0,0)), f - vec3(1,0,0)), u.x),
            mix(dot(nz_grad3(i + vec3(0,1,0)), f - vec3(0,1,0)),
                dot(nz_grad3(i + vec3(1,1,0)), f - vec3(1,1,0)), u.x), u.y),
        mix(mix(dot(nz_grad3(i + vec3(0,0,1)), f - vec3(0,0,1)),
                dot(nz_grad3(i + vec3(1,0,1)), f - vec3(1,0,1)), u.x),
            mix(dot(nz_grad3(i + vec3(0,1,1)), f - vec3(0,1,1)),
                dot(nz_grad3(i + vec3(1,1,1)), f - vec3(1,1,1)), u.x), u.y), u.z);
    return n * 1.1547;
}
""")

lib("noise/simplex.glsl", ["gradient.glsl"],
    "Compact 2D simplex noise (IQ). 3D variant blends three planes.", r"""
float nz_simplex2(vec2 p) {
    const float K1 = 0.366025404; // (sqrt(3)-1)/2
    const float K2 = 0.211324865; // (3-sqrt(3))/6
    vec2 i = floor(p + (p.x + p.y) * K1);
    vec2 a = p - i + (i.x + i.y) * K2;
    float m = step(a.y, a.x);
    vec2 o = vec2(m, 1.0 - m);
    vec2 b = a - o + K2;
    vec2 c = a - 1.0 + 2.0 * K2;
    vec3 h = max(0.5 - vec3(dot(a, a), dot(b, b), dot(c, c)), 0.0);
    vec3 n = h * h * h * h * vec3(dot(a, nz_grad2(i)),
                                  dot(b, nz_grad2(i + o)),
                                  dot(c, nz_grad2(i + 1.0)));
    return dot(n, vec3(70.0));
}
float nz_simplex3(vec3 p) {
    return (nz_simplex2(p.xy) + nz_simplex2(p.yz) + nz_simplex2(p.zx)) * (1.0 / 3.0);
}
""")

lib("noise/worley.glsl", ["hash.glsl", "../core/math.glsl"],
    "Worley / cellular noise (nearest feature-point distance).", r"""
float nz_worley2(vec2 p) {
    vec2 n = floor(p), f = fract(p);
    float d = 1.0;
    for (int j = -1; j <= 1; ++j)
    for (int i = -1; i <= 1; ++i) {
        vec2 g = vec2(float(i), float(j));
        vec2 r = g + nz_hash22(n + g) - f;
        d = min(d, dot(r, r));
    }
    return sqrt(d);
}
float nz_worley3(vec3 p) {
    vec3 n = floor(p), f = fract(p);
    float d = 1.0;
    for (int k = -1; k <= 1; ++k)
    for (int j = -1; j <= 1; ++j)
    for (int i = -1; i <= 1; ++i) {
        vec3 g = vec3(float(i), float(j), float(k));
        vec3 r = g + nz_hash33(n + g) - f;
        d = min(d, dot(r, r));
    }
    return sqrt(d);
}
""")

lib("noise/fbm.glsl", ["perlin.glsl", "simplex.glsl", "worley.glsl"],
    "Fractal sums: fbm, ridged, turbulence, cellular.", r"""
float nz_fbm2(vec2 p, int oct) {
    float a = 0.5, s = 0.0;
    mat2 m = mat2(1.6, 1.2, -1.2, 1.6);
    for (int i = 0; i < oct; ++i) { s += a * nz_perlin2(p); p = m * p; a *= 0.5; }
    return s;
}
float nz_fbm3(vec3 p, int oct) {
    float a = 0.5, s = 0.0;
    for (int i = 0; i < oct; ++i) { s += a * nz_perlin3(p); p *= 2.02; a *= 0.5; }
    return s;
}
float nz_ridged3(vec3 p, int oct) {
    float a = 0.5, s = 0.0;
    for (int i = 0; i < oct; ++i) { float n = 1.0 - abs(nz_simplex3(p)); s += a * n * n; p *= 2.07; a *= 0.5; }
    return s;
}
float nz_turbulence3(vec3 p, int oct) {
    float a = 0.5, s = 0.0;
    for (int i = 0; i < oct; ++i) { s += a * abs(nz_simplex3(p)); p *= 2.03; a *= 0.5; }
    return s;
}
float nz_cellular_fbm3(vec3 p, int oct) {
    float a = 0.5, s = 0.0;
    for (int i = 0; i < oct; ++i) { s += a * nz_worley3(p); p *= 2.0; a *= 0.5; }
    return s;
}
""")

lib("noise/domain_warp.glsl", ["fbm.glsl", "perlin.glsl"],
    "Domain warping for organic-looking noise fields.", r"""
vec2 nz_warp2(vec2 p, float amt) {
    vec2 q = vec2(nz_fbm2(p, 4), nz_fbm2(p + vec2(5.2, 1.3), 4));
    return p + amt * q;
}
vec3 nz_warp3(vec3 p, float amt) {
    vec3 q = vec3(nz_fbm3(p,                       4),
                  nz_fbm3(p + vec3(7.7, 2.1, 9.3), 4),
                  nz_fbm3(p + vec3(1.1, 8.2, 3.4), 4));
    return p + amt * q;
}
float nz_warped_fbm3(vec3 p, int oct, float amt) { return nz_fbm3(nz_warp3(p, amt), oct); }
""")

lib("noise/curl.glsl", ["perlin.glsl", "../core/math.glsl"],
    "Divergence-free curl noise (for the aurora streamers).", r"""
vec3 nz_curl3(vec3 p) {
    const float e = 0.1;
    vec3 dx = vec3(e, 0.0, 0.0), dy = vec3(0.0, e, 0.0), dz = vec3(0.0, 0.0, e);
    vec3 grad = vec3(nz_perlin3(p + dx) - nz_perlin3(p - dx),
                     nz_perlin3(p + dy) - nz_perlin3(p - dy),
                     nz_perlin3(p + dz) - nz_perlin3(p - dz)) / (2.0 * e);
    return core_safe_normalize(vec3(grad.y - grad.z, grad.z - grad.x, grad.x - grad.y));
}
""")

# --- color ------------------------------------------------------------------

lib("color/spaces.glsl", ["../core/math.glsl"],
    "Color-space conversions (sRGB / HSV / YCoCg).", r"""
vec3 col_srgb_to_linear(vec3 c) {
    return mix(c / 12.92, pow(max(c + 0.055, 0.0) / 1.055, vec3(2.4)), step(0.04045, c));
}
vec3 col_linear_to_srgb(vec3 c) {
    return mix(c * 12.92, 1.055 * pow(max(c, 0.0), vec3(1.0 / 2.4)) - 0.055, step(0.0031308, c));
}
vec3 col_rgb_to_hsv(vec3 c) {
    vec4 K = vec4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
    vec4 p = mix(vec4(c.bg, K.wz), vec4(c.gb, K.xy), step(c.b, c.g));
    vec4 q = mix(vec4(p.xyw, c.r), vec4(c.r, p.yzx), step(p.x, c.r));
    float d = q.x - min(q.w, q.y);
    return vec3(abs(q.z + (q.w - q.y) / (6.0 * d + CORE_EPS)), d / (q.x + CORE_EPS), q.x);
}
vec3 col_hsv_to_rgb(vec3 c) {
    vec3 p = abs(fract(c.xxx + vec3(1.0, 2.0 / 3.0, 1.0 / 3.0)) * 6.0 - 3.0);
    return c.z * mix(vec3(1.0), core_saturate(p - 1.0), c.y);
}
vec3 col_rgb_to_ycocg(vec3 c) {
    return vec3(0.25 * c.r + 0.5 * c.g + 0.25 * c.b,
                0.5  * c.r            - 0.5  * c.b,
               -0.25 * c.r + 0.5 * c.g - 0.25 * c.b);
}
""")

lib("color/blackbody.glsl", ["spaces.glsl", "../core/constants.glsl"],
    "Planckian-locus approximation: kelvin -> linear RGB.", r"""
vec3 col_blackbody(float kelvin) {
    float t = clamp(kelvin, 1000.0, 15000.0) / 100.0;
    vec3 c;
    c.r = t <= 66.0 ? 1.0 : core_saturate(1.292936 * pow(t - 60.0, -0.1332047));
    c.g = t <= 66.0 ? core_saturate(0.3900816 * log(t)        - 0.6318414)
                    : core_saturate(1.1298909 * pow(t - 60.0, -0.0755148));
    c.b = t >= 66.0 ? 1.0
        : (t <= 19.0 ? 0.0 : core_saturate(0.5432068 * log(t - 10.0) - 1.196254));
    return col_srgb_to_linear(c);
}
""")

lib("color/palette.glsl", ["spaces.glsl", "../core/constants.glsl"],
    "Inigo Quilez cosine palettes.", r"""
vec3 col_cosine_palette(float t, vec3 a, vec3 b, vec3 c, vec3 d) {
    return a + b * cos(CORE_TAU * (c * t + d));
}
vec3 col_palette_default(float t) {
    return col_cosine_palette(t, vec3(0.5), vec3(0.5), vec3(1.0), vec3(0.0, 0.33, 0.67));
}
vec3 col_palette_fire(float t) {
    return col_cosine_palette(t, vec3(0.5, 0.2, 0.1), vec3(0.5, 0.3, 0.1),
                                 vec3(1.0, 1.0, 0.5), vec3(0.0, 0.15, 0.20));
}
vec3 col_palette_ice(float t) {
    return col_cosine_palette(t, vec3(0.6, 0.7, 0.8), vec3(0.3, 0.3, 0.4),
                                 vec3(1.0), vec3(0.0, 0.10, 0.20));
}
""")

lib("color/tonemap.glsl", ["spaces.glsl"],
    "HDR -> LDR operators (Reinhard / ACES / Uncharted2 / AgX-ish).", r"""
vec3 col_tonemap_reinhard(vec3 c) { return c / (1.0 + c); }
vec3 col_tonemap_aces(vec3 x) {
    const float a = 2.51, b = 0.03, c = 2.43, d = 0.59, e = 0.14;
    return core_saturate((x * (a * x + b)) / (x * (c * x + d) + e));
}
vec3 col_tonemap_uncharted2(vec3 x) {
    const float A = 0.15, B = 0.50, C = 0.10, D = 0.20, E = 0.02, F = 0.30, W = 11.2;
    vec3  cur = ((x * (A * x + C * B) + D * E) / (x * (A * x + B) + D * F)) - E / F;
    float wht = (((W * (A * W + C * B) + D * E) / (W * (A * W + B) + D * F)) - E / F);
    return cur / max(wht, CORE_EPS);
}
vec3 col_tonemap_agx(vec3 c) {
    c = max(c, vec3(0.0));
    return col_linear_to_srgb(c / (c + 0.155) * 1.019);
}
""")

lib("color/grading.glsl", ["spaces.glsl", "tonemap.glsl"],
    "Color grading: lift/gamma/gain, contrast, saturation, white balance.", r"""
vec3 col_lift_gamma_gain(vec3 c, vec3 lift, vec3 gamma, vec3 gain) {
    c = c * gain + lift;
    return pow(max(c, 0.0), 1.0 / max(gamma, CORE_EPS));
}
vec3 col_contrast(vec3 c, float k)   { return (c - 0.5) * k + 0.5; }
vec3 col_saturation(vec3 c, float s) { return mix(vec3(core_luminance(c)), c, s); }
vec3 col_white_balance(vec3 c, float temp, float tint) {
    return c * vec3(1.0 + temp, 1.0 + 0.5 * tint, 1.0 - temp);
}
vec3 col_grade_cinematic(vec3 c) {
    c = col_white_balance(c, 0.06, -0.03);
    c = col_contrast(c, 1.08);
    c = col_saturation(c, 1.12);
    return col_tonemap_aces(c);
}
""")

lib("color/dither.glsl", ["../noise/hash.glsl"],
    "Output dithering (white-noise + 4x4 ordered Bayer).", r"""
float col_dither_value(vec2 frag) { return nz_hash21(frag) - 0.5; }
vec3  col_apply_dither(vec3 c, vec2 frag, float amt) { return c + col_dither_value(frag) * amt; }
float col_bayer4(vec2 frag) {
    int bayer[16] = int[16](0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5);
    ivec2 q = ivec2(mod(frag, 4.0));
    return float(bayer[q.x + q.y * 4]) / 16.0 - 0.5;
}
""")

# --- brdf -------------------------------------------------------------------

lib("brdf/fresnel.glsl", ["../core/constants.glsl", "../core/math.glsl"],
    "Fresnel terms.", r"""
vec3  brdf_f_schlick(vec3 f0, float vh)       { return f0 + (1.0 - f0) * core_pow5(1.0 - core_saturate(vh)); }
vec3  brdf_f_schlick_rough(vec3 f0, float nv, float r) { return f0 + (max(vec3(1.0 - r), f0) - f0) * core_pow5(1.0 - core_saturate(nv)); }
float brdf_f_schlick90(float f0, float f90, float vh) { return f0 + (f90 - f0) * core_pow5(1.0 - core_saturate(vh)); }
float brdf_ior_to_f0(float ior) { float r = (ior - 1.0) / (ior + 1.0); return r * r; }
""")

lib("brdf/distribution.glsl", ["../core/math.glsl", "../core/constants.glsl"],
    "Microfacet normal-distribution functions.", r"""
float brdf_d_ggx(float nh, float a) {
    float a2 = a * a;
    float d  = (nh * a2 - nh) * nh + 1.0;
    return a2 / max(CORE_PI * d * d, CORE_EPS);
}
float brdf_d_beckmann(float nh, float a) {
    float a2 = a * a, nh2 = max(nh * nh, CORE_EPS);
    return exp((nh2 - 1.0) / (a2 * nh2)) / max(CORE_PI * a2 * nh2 * nh2, CORE_EPS);
}
float brdf_d_ggx_aniso(float nh, vec3 h, vec3 t, vec3 b, float at, float ab) {
    float th = dot(t, h), bh = dot(b, h);
    float d  = th * th / max(at * at, CORE_EPS) + bh * bh / max(ab * ab, CORE_EPS) + nh * nh;
    return 1.0 / max(CORE_PI * at * ab * d * d, CORE_EPS);
}
""")

lib("brdf/geometry.glsl", ["distribution.glsl", "../core/math.glsl"],
    "Microfacet geometry / visibility terms (Smith).", r"""
float brdf_g1_smith_ggx(float nx, float a) {
    float a2 = a * a;
    return 2.0 * nx / max(nx + sqrt(a2 + (1.0 - a2) * nx * nx), CORE_EPS);
}
float brdf_g_smith(float nl, float nv, float a) {
    return brdf_g1_smith_ggx(nl, a) * brdf_g1_smith_ggx(nv, a);
}
float brdf_v_smith_ggx_correlated(float nl, float nv, float a) {
    float a2 = a * a;
    float gv = nl * sqrt(nv * nv * (1.0 - a2) + a2);
    float gl = nv * sqrt(nl * nl * (1.0 - a2) + a2);
    return 0.5 / max(gv + gl, CORE_EPS);
}
""")

lib("brdf/diffuse.glsl", ["fresnel.glsl", "../core/constants.glsl"],
    "Diffuse lobes (Lambert / Burley / Oren-Nayar).", r"""
vec3 brdf_lambert(vec3 albedo) { return albedo * CORE_INV_PI; }
vec3 brdf_burley(vec3 albedo, float nl, float nv, float lh, float rough) {
    float f90 = 0.5 + 2.0 * rough * lh * lh;
    float l   = brdf_f_schlick90(1.0, f90, nl);
    float v   = brdf_f_schlick90(1.0, f90, nv);
    return albedo * CORE_INV_PI * l * v;
}
vec3 brdf_oren_nayar(vec3 albedo, float nl, float nv, float lv, float rough) {
    float s = rough * rough;
    float a = 1.0 - 0.5 * s / (s + 0.33);
    float b = 0.45 * s / (s + 0.09);
    float c = max(0.0, lv - nl * nv);
    return albedo * CORE_INV_PI * (a + b * c / max(max(nl, nv), CORE_EPS)) * nl;
}
""")

lib("brdf/specular.glsl", ["distribution.glsl", "geometry.glsl", "fresnel.glsl"],
    "Cook-Torrance specular (isotropic + anisotropic).", r"""
vec3 brdf_cook_torrance(vec3 f0, float nl, float nv, float nh, float vh, float rough) {
    float a = max(rough * rough, 1.0e-3);
    float D = brdf_d_ggx(nh, a);
    float V = brdf_v_smith_ggx_correlated(nl, nv, a);
    vec3  F = brdf_f_schlick(f0, vh);
    return D * V * F;
}
vec3 brdf_specular_aniso(vec3 f0, vec3 n, vec3 v, vec3 l, vec3 t, vec3 b, float ax, float ay) {
    vec3  h  = normalize(v + l);
    float nh = max(dot(n, h), 0.0), vh = max(dot(v, h), 0.0);
    float nl = max(dot(n, l), 0.0), nv = max(dot(n, v), 1.0e-4);
    float D  = brdf_d_ggx_aniso(nh, h, t, b, ax, ay);
    float V  = brdf_v_smith_ggx_correlated(nl, nv, 0.5 * (ax + ay));
    return D * V * brdf_f_schlick(f0, vh);
}
""")

lib("brdf/sheen.glsl", ["../core/constants.glsl", "../core/math.glsl"],
    "Charlie sheen lobe (cloth).", r"""
float brdf_d_charlie(float nh, float rough) {
    float inv = 1.0 / max(rough, CORE_EPS);
    float c   = 1.0 - nh * nh;
    return (2.0 + inv) * pow(c, inv * 0.5) / CORE_TAU;
}
vec3 brdf_sheen(vec3 sheenColor, float nl, float nv, float nh, float rough) {
    float D = brdf_d_charlie(nh, rough);
    float V = 1.0 / max(4.0 * (nl + nv - nl * nv), CORE_EPS);
    return sheenColor * D * V;
}
""")

lib("brdf/clearcoat.glsl", ["specular.glsl", "fresnel.glsl"],
    "Clearcoat lobe (thin dielectric layer over the base).", r"""
float brdf_clearcoat(float nl, float nv, float nh, float vh, float ccRough) {
    float a = max(ccRough * ccRough, 1.0e-3);
    float D = brdf_d_ggx(nh, a);
    float V = brdf_v_smith_ggx_correlated(nl, nv, a);
    float F = brdf_f_schlick90(0.04, 1.0, vh);
    return D * V * F;
}
""")

lib("brdf/iridescence.glsl", ["fresnel.glsl", "../color/spaces.glsl"],
    "Cheap thin-film interference tint.", r"""
vec3 brdf_iridescence(float vh, float thicknessNm, float ior) {
    float opd   = 2.0 * ior * thicknessNm * core_saturate(vh);
    vec3  phase = CORE_TAU * opd / vec3(680.0, 550.0, 440.0);
    return col_srgb_to_linear(0.5 + 0.5 * cos(phase));
}
""")

lib("brdf/subsurface.glsl", ["diffuse.glsl", "../noise/fbm.glsl"],
    "Approximate subsurface scattering (wrap + thickness fbm).", r"""
vec3 brdf_sss_wrap(vec3 albedo, float nl, float wrap) {
    float d = max(0.0, (nl + wrap) / (1.0 + wrap));
    return brdf_lambert(albedo) * d;
}
vec3 brdf_sss_thickness(vec3 albedo, vec3 pos, float baseThick) {
    float t = max(baseThick + 0.25 * nz_fbm3(pos * 4.0, 4), 0.0);
    return albedo * exp(-vec3(1.0, 2.2, 3.4) * t);
}
""")

lib("brdf/material.glsl",
    ["specular.glsl", "diffuse.glsl", "sheen.glsl", "clearcoat.glsl",
     "iridescence.glsl", "subsurface.glsl"],
    "BrdfSurface struct + the full BRDF evaluation that ties the lobes together.", r"""
struct BrdfSurface {
    vec3  albedo;
    vec3  f0;
    float roughness;
    float metallic;
    float clearcoat;
    float clearcoatRoughness;
    vec3  sheenColor;
    float sheenRoughness;
    float subsurface;
    float iridescence;
    float iridescenceThicknessNm;
};
BrdfSurface brdf_default_surface() {
    BrdfSurface s;
    s.albedo = vec3(0.8); s.f0 = vec3(0.04); s.roughness = 0.5; s.metallic = 0.0;
    s.clearcoat = 0.0; s.clearcoatRoughness = 0.1;
    s.sheenColor = vec3(0.0); s.sheenRoughness = 0.3;
    s.subsurface = 0.0; s.iridescence = 0.0; s.iridescenceThicknessNm = 400.0;
    return s;
}
vec3 brdf_evaluate(BrdfSurface s, vec3 n, vec3 v, vec3 l) {
    vec3  h  = normalize(v + l);
    float nl = max(dot(n, l), 0.0);
    float nv = max(dot(n, v), 1.0e-4);
    float nh = max(dot(n, h), 0.0);
    float vh = max(dot(v, h), 0.0);
    float lh = max(dot(l, h), 0.0);
    if (nl <= 0.0) return vec3(0.0);

    vec3 diffColor = s.albedo * (1.0 - s.metallic);
    vec3 f0        = mix(s.f0, s.albedo, s.metallic);

    vec3 diffuse  = brdf_burley(diffColor, nl, nv, lh, s.roughness);
    vec3 spec     = brdf_cook_torrance(f0, nl, nv, nh, vh, s.roughness);
    vec3 result   = (diffuse + spec) * nl;

    if (s.clearcoat > 0.0)
        result += vec3(brdf_clearcoat(nl, nv, nh, vh, s.clearcoatRoughness)) * s.clearcoat * nl;
    if (dot(s.sheenColor, s.sheenColor) > 0.0)
        result += brdf_sheen(s.sheenColor, nl, nv, nh, s.sheenRoughness) * nl;
    if (s.subsurface > 0.0)
        result += brdf_sss_wrap(diffColor, dot(n, l), 0.5) * s.subsurface;
    if (s.iridescence > 0.0)
        result += brdf_iridescence(vh, s.iridescenceThicknessNm, 1.3) * s.iridescence * spec;
    return result;
}
""")

# --- lighting ---------------------------------------------------------------

lib("lighting/attenuation.glsl", ["../core/math.glsl"],
    "Light falloff: inverse-square with windowing, spot cone.", r"""
float lit_distance_attenuation(float dist, float range) {
    float n = dist / max(range, CORE_EPS);
    float w = core_saturate(1.0 - n * n * n * n);
    return w * w / max(dist * dist, CORE_EPS);
}
float lit_spot_attenuation(vec3 l, vec3 spotDir, float cosInner, float cosOuter) {
    float c = dot(-l, core_safe_normalize(spotDir));
    return core_saturate((c - cosOuter) / max(cosInner - cosOuter, CORE_EPS));
}
""")

lib("lighting/shadow.glsl", ["../core/sampling.glsl", "../noise/hash.glsl", "../core/packing.glsl"],
    "Procedural shadow stand-in + PCF filtering (no shadow map needed).", r"""
float lit_shadow_sample(vec3 worldPos) {
    return smoothstep(0.2, 0.8, nz_hash31(floor(worldPos * 3.0)));
}
float lit_pcf(vec3 worldPos, float radius, int taps) {
    float s = 0.0;
    for (int i = 0; i < taps; ++i) {
        vec2 o = core_concentric_disk(core_hammersley(uint(i), uint(taps))) * radius;
        s += lit_shadow_sample(worldPos + vec3(o, 0.0));
    }
    return s / float(max(taps, 1));
}
vec2 lit_encode_shadow_normal(vec3 n) { return core_pack_normal_oct(n); }
""")

lib("lighting/punctual.glsl", ["attenuation.glsl", "shadow.glsl", "../brdf/material.glsl"],
    "Directional / point / spot lights evaluated against a BrdfSurface.", r"""
vec3 lit_directional(BrdfSurface s, vec3 n, vec3 v, vec3 lightDir, vec3 radiance) {
    vec3 l = core_safe_normalize(-lightDir);
    return brdf_evaluate(s, n, v, l) * radiance;
}
vec3 lit_point(BrdfSurface s, vec3 n, vec3 v, vec3 worldPos, vec3 lightPos, vec3 color, float range) {
    vec3  d    = lightPos - worldPos;
    float dist = length(d);
    vec3  l    = d / max(dist, CORE_EPS);
    float a    = lit_distance_attenuation(dist, range);
    float sh   = lit_pcf(worldPos, 0.02, 4);
    return brdf_evaluate(s, n, v, l) * color * a * sh;
}
vec3 lit_spot(BrdfSurface s, vec3 n, vec3 v, vec3 worldPos, vec3 lightPos, vec3 spotDir,
              vec3 color, float range, float inner, float outer) {
    vec3  d    = lightPos - worldPos;
    float dist = length(d);
    vec3  l    = d / max(dist, CORE_EPS);
    float a    = lit_distance_attenuation(dist, range)
               * lit_spot_attenuation(l, spotDir, cos(inner), cos(outer));
    return brdf_evaluate(s, n, v, l) * color * a;
}
""")

lib("lighting/area.glsl", ["../brdf/specular.glsl", "../core/math.glsl"],
    "Representative-point area lights (sphere / tube).", r"""
vec3 lit_sphere_light(vec3 n, vec3 v, vec3 worldPos, vec3 lightPos, float lightRadius,
                      vec3 color, float rough, vec3 f0) {
    vec3 r           = reflect(-v, n);
    vec3 L           = lightPos - worldPos;
    vec3 centerToRay = dot(L, r) * r - L;
    vec3 closest     = L + centerToRay * core_saturate(lightRadius / max(length(centerToRay), CORE_EPS));
    vec3 l           = core_safe_normalize(closest);
    vec3 h           = normalize(v + l);
    float nl = max(dot(n, l), 0.0), nv = max(dot(n, v), 1.0e-4);
    float nh = max(dot(n, h), 0.0), vh = max(dot(v, h), 0.0);
    return brdf_cook_torrance(f0, nl, nv, nh, vh, rough) * color * nl;
}
vec3 lit_tube_light(vec3 n, vec3 v, vec3 worldPos, vec3 p0, vec3 p1, vec3 color, float rough, vec3 f0) {
    return lit_sphere_light(n, v, worldPos, mix(p0, p1, 0.5), 0.1, color, rough, f0);
}
""")

lib("lighting/ibl.glsl",
    ["../brdf/specular.glsl", "../color/spaces.glsl", "../core/sampling.glsl", "../core/coordinate.glsl"],
    "Analytic environment IBL stand-in (no cubemap): split-sum approximation.", r"""
vec3 lit_env_radiance(vec3 dir) {
    float t = core_saturate(dir.y * 0.5 + 0.5);
    vec3 horizon = vec3(0.70, 0.75, 0.85);
    vec3 zenith  = vec3(0.15, 0.25, 0.55);
    vec3 ground  = vec3(0.12, 0.10, 0.09);
    return dir.y > 0.0 ? mix(horizon, zenith, t) : mix(horizon, ground, -dir.y);
}
vec3 lit_ibl_diffuse(vec3 n, vec3 albedo) {
    vec3 irr = vec3(0.0);
    const int N = 8;
    for (int i = 0; i < N; ++i) {
        vec3 dir = core_cosine_hemisphere(core_hammersley(uint(i), uint(N)));
        irr += lit_env_radiance(core_safe_normalize(n + dir));
    }
    return irr / float(N) * albedo;
}
vec2 lit_env_brdf_approx(float nv, float rough) {
    const vec4 c0 = vec4(-1.0, -0.0275, -0.572,  0.022);
    const vec4 c1 = vec4( 1.0,  0.0425,  1.040, -0.040);
    vec4  r    = rough * c0 + c1;
    float a004 = min(r.x * r.x, exp2(-9.28 * nv)) * r.x + r.y;
    return vec2(-1.04, 1.04) * a004 + r.zw;
}
vec3 lit_ibl_specular(vec3 n, vec3 v, vec3 f0, float rough) {
    vec3  r          = reflect(-v, n);
    float nv         = max(dot(n, v), 1.0e-4);
    vec3  prefilter  = lit_env_radiance(r) * mix(1.0, 0.4, rough);
    vec2  ab         = lit_env_brdf_approx(nv, rough);
    return prefilter * (f0 * ab.x + ab.y);
}
""")

lib("lighting/ssao.glsl", ["../noise/hash.glsl", "../core/sampling.glsl"],
    "Screen-space ambient occlusion stand-in driven by a procedural height field.", r"""
float lit_ssao(vec3 worldPos, vec3 n, float radius) {
    float occ = 0.0;
    const int N = 8;
    for (int i = 0; i < N; ++i) {
        vec3  s          = worldPos + (core_cosine_hemisphere(core_hammersley(uint(i), uint(N))) * 2.0 - 1.0) * radius;
        float occluderH  = nz_hash31(floor(s * 2.0)) * radius;
        occ += step(s.y, occluderH) * 0.5;
    }
    return 1.0 - occ / float(N);
}
float lit_micro_ao(vec3 worldPos) { return mix(0.7, 1.0, nz_hash21(worldPos.xz * 7.0)); }
""")

lib("lighting/ssr.glsl", ["../core/sampling.glsl", "../color/spaces.glsl"],
    "Screen-space reflection stand-in (tints a reflected analytic env).", r"""
vec3 lit_ssr(vec3 n, vec3 v, vec3 baseColor, float rough) {
    vec3  r    = reflect(-v, n);
    float fade = core_saturate(1.0 - rough * 1.5);
    vec3  env  = col_srgb_to_linear(vec3(0.5, 0.6, 0.8) + 0.3 * r);
    return mix(baseColor, env, fade * 0.25);
}
""")

lib("lighting/gi.glsl", ["ibl.glsl", "../core/sampling.glsl", "../noise/hash.glsl"],
    "Crude irradiance-probe stand-in (a few jittered env samples).", r"""
vec3 lit_gi_irradiance(vec3 worldPos, vec3 n) {
    vec3 sum = vec3(0.0);
    const int N = 6;
    for (int i = 0; i < N; ++i) {
        vec3 d = core_cosine_hemisphere(core_hammersley(uint(i), uint(N)));
        sum += lit_env_radiance(core_safe_normalize(n + d * 0.6)) * (0.8 + 0.2 * nz_hash31(worldPos + d));
    }
    return sum / float(N);
}
""")

# --- atmosphere -------------------------------------------------------------

lib("atmosphere/phase.glsl", ["../core/constants.glsl"],
    "Scattering phase functions (Rayleigh / Mie / Henyey-Greenstein).", r"""
float atm_rayleigh_phase(float cosT) { return 3.0 / (16.0 * CORE_PI) * (1.0 + cosT * cosT); }
float atm_hg_phase(float cosT, float g) {
    float g2 = g * g;
    return (1.0 - g2) / (4.0 * CORE_PI * pow(1.0 + g2 - 2.0 * g * cosT, 1.5));
}
float atm_mie_phase(float cosT, float g) {
    return mix(atm_hg_phase(cosT, g), atm_hg_phase(cosT, -0.15), 0.4);
}
""")

lib("atmosphere/density.glsl", ["../core/math.glsl"],
    "Atmospheric density profiles vs. altitude.", r"""
float atm_density_rayleigh(float h) { return exp(-max(h, 0.0) / 8.0); }
float atm_density_mie(float h)      { return exp(-max(h, 0.0) / 1.2); }
float atm_density_ozone(float h)    { return max(0.0, 1.0 - abs(h - 25.0) / 15.0); }
""")

lib("atmosphere/transmittance.glsl", ["density.glsl", "phase.glsl"],
    "Optical-depth integral -> transmittance along a ray.", r"""
vec3 atm_transmittance(float altKm, float cosZenith, float lengthKm) {
    const vec3 betaR = vec3(5.8e-3, 13.5e-3, 33.1e-3);
    const vec3 betaM = vec3(4.0e-3);
    float steps = 6.0;
    float dt    = lengthKm / steps;
    float odR = 0.0, odM = 0.0;
    for (int i = 0; i < 6; ++i) {
        float h = altKm + (float(i) + 0.5) * dt * max(cosZenith, 0.05);
        odR += atm_density_rayleigh(h) * dt;
        odM += atm_density_mie(h)      * dt;
    }
    return exp(-(betaR * odR + betaM * 1.1 * odM));
}
""")

lib("atmosphere/multiscatter.glsl", ["transmittance.glsl", "phase.glsl"],
    "Single + cheap multiple-scattering sky radiance.", r"""
vec3 atm_sky_radiance(vec3 rayDir, vec3 sunDir) {
    const vec3 betaR = vec3(5.8e-3, 13.5e-3, 33.1e-3);
    float cosT  = dot(rayDir, sunDir);
    float pR    = atm_rayleigh_phase(cosT);
    float pM    = atm_mie_phase(cosT, 0.76);
    vec3  Tr    = atm_transmittance(0.5, max(sunDir.y, 0.05), 24.0);
    vec3  single = betaR * pR * 40.0 + vec3(pM) * 8.0;
    vec3  multi  = betaR * 6.0;        // crude isotropic multi-scatter floor
    return (single + multi) * Tr;
}
""")

lib("atmosphere/sky.glsl", ["multiscatter.glsl", "../color/blackbody.glsl", "../color/spaces.glsl"],
    "Full sky model: scattering + a warm-tinted sun disc.", r"""
vec3 atm_sun_disc(vec3 rayDir, vec3 sunDir, float angularRadius) {
    float c = dot(rayDir, sunDir);
    float d = acos(clamp(c, -1.0, 1.0));
    float disc = smoothstep(angularRadius, angularRadius * 0.7, d);
    return disc * col_blackbody(5600.0) * 30.0;
}
vec3 atm_sky(vec3 rayDir, vec3 sunDir) {
    vec3 sky = atm_sky_radiance(rayDir, sunDir);
    sky += atm_sun_disc(rayDir, sunDir, 0.03);
    float horizon = exp(-max(rayDir.y, 0.0) * 6.0);
    sky = mix(sky, col_srgb_to_linear(vec3(0.55, 0.45, 0.40)), horizon * 0.3);
    return sky;
}
""")

lib("atmosphere/clouds.glsl", ["../noise/fbm.glsl", "../noise/domain_warp.glsl", "phase.glsl"],
    "Volumetric-ish cloud layer (raymarched fbm density).", r"""
float atm_cloud_density(vec3 p) {
    float base = nz_warped_fbm3(p * 0.6, 5, 0.4);
    float coverage = 0.45;
    return core_saturate(base - coverage) / (1.0 - coverage);
}
vec4 atm_clouds(vec3 ro, vec3 rd, vec3 sunDir, float t) {
    vec3  col = vec3(0.0);
    float trans = 1.0;
    vec3  p   = ro + vec3(0.0, 0.0, 0.0);
    for (int i = 0; i < 8; ++i) {
        p += rd * 0.35;
        float dens = atm_cloud_density(p + vec3(0.0, 0.0, t * 0.05));
        if (dens > 0.0) {
            float ph = atm_hg_phase(dot(rd, sunDir), 0.4);
            vec3  c  = mix(vec3(0.4, 0.45, 0.55), vec3(1.0), 0.5 + 0.5 * ph);
            col   += trans * dens * c * 0.25;
            trans *= exp(-dens * 0.6);
        }
    }
    return vec4(col, 1.0 - trans);
}
""")

lib("atmosphere/aurora.glsl", ["../noise/curl.glsl", "../noise/fbm.glsl", "../color/blackbody.glsl"],
    "Aurora streamers advected by curl noise.", r"""
vec3 atm_aurora(vec3 rayDir, float t) {
    if (rayDir.y < 0.05) return vec3(0.0);
    vec3  p  = rayDir * 4.0 + vec3(0.0, 0.0, t * 0.2);
    vec3  fl = nz_curl3(p);
    float band = nz_fbm3(p * 1.5 + fl, 4);
    float curtain = smoothstep(0.1, 0.6, abs(band)) * smoothstep(0.05, 0.4, rayDir.y);
    vec3  green = vec3(0.1, 1.0, 0.4);
    vec3  pink  = col_blackbody(2200.0);
    return curtain * mix(green, pink, core_saturate(band * 0.5 + 0.5)) * 0.6;
}
""")

lib("atmosphere/stars.glsl", ["../noise/hash.glsl", "../color/blackbody.glsl"],
    "Procedural starfield (twinkling by hashed cells).", r"""
vec3 atm_starfield(vec3 rayDir, float t) {
    vec3  cell = floor(rayDir * 200.0);
    float h    = nz_hash31(cell);
    if (h < 0.995) return vec3(0.0);
    float twk  = 0.6 + 0.4 * sin(t * 3.0 + h * 100.0);
    float temp = mix(3000.0, 9000.0, nz_hash11(h));
    return col_blackbody(temp) * twk * 1.5 * smoothstep(0.0, 0.1, rayDir.y);
}
""")

# --- sdf --------------------------------------------------------------------

lib("sdf/primitives.glsl", ["../core/math.glsl"],
    "Signed-distance primitives (IQ).", r"""
float sdf_sphere(vec3 p, float r)      { return length(p) - r; }
float sdf_box(vec3 p, vec3 b)          { vec3 q = abs(p) - b; return length(max(q, 0.0)) + min(core_max3(q), 0.0); }
float sdf_round_box(vec3 p, vec3 b, float r) { return sdf_box(p, b) - r; }
float sdf_torus(vec3 p, vec2 t)        { vec2 q = vec2(length(p.xz) - t.x, p.y); return length(q) - t.y; }
float sdf_capsule(vec3 p, vec3 a, vec3 b, float r) {
    vec3 pa = p - a, ba = b - a;
    float h = clamp(dot(pa, ba) / max(dot(ba, ba), CORE_EPS), 0.0, 1.0);
    return length(pa - ba * h) - r;
}
float sdf_plane(vec3 p, vec3 n, float h) { return dot(p, core_safe_normalize(n)) + h; }
float sdf_octahedron(vec3 p, float s)  { p = abs(p); return (p.x + p.y + p.z - s) * 0.57735027; }
""")

lib("sdf/ops.glsl", ["primitives.glsl"],
    "SDF combinators (smooth union / subtract / intersect / shells).", r"""
float sdf_union(float a, float b)       { return min(a, b); }
float sdf_subtract(float a, float b)    { return max(a, -b); }
float sdf_intersect(float a, float b)   { return max(a, b); }
float sdf_smin(float a, float b, float k) { return core_smooth_min(a, b, k); }
float sdf_smax(float a, float b, float k) { return -core_smooth_min(-a, -b, k); }
float sdf_round(float d, float r)       { return d - r; }
float sdf_onion(float d, float thick)   { return abs(d) - thick; }
""")

lib("sdf/repetition.glsl", ["ops.glsl", "../core/math.glsl"],
    "Domain repetition / mirroring for SDFs.", r"""
vec3 sdf_repeat(vec3 p, vec3 c)   { return mod(p + 0.5 * c, c) - 0.5 * c; }
vec3 sdf_mirror(vec3 p)           { return abs(p); }
vec2 sdf_polar_repeat(vec2 p, float n) {
    float ang = atan(p.y, p.x);
    float seg = CORE_TAU / n;
    ang = mod(ang + 0.5 * seg, seg) - 0.5 * seg;
    return length(p) * vec2(cos(ang), sin(ang));
}
""")

lib("sdf/deform.glsl", ["../noise/fbm.glsl", "../core/quaternion.glsl"],
    "SDF deformers: noise displacement, twist, bend.", r"""
float sdf_displace(float d, vec3 p, float amt, float freq) { return d + amt * nz_fbm3(p * freq, 4); }
vec3  sdf_twist(vec3 p, float k)   { float a = k * p.y; return core_quat_rotate(core_quat_axis_angle(vec3(0,1,0), a), p); }
vec3  sdf_bend(vec3 p, float k)    { float a = k * p.x; mat2 m = mat2(cos(a), -sin(a), sin(a), cos(a)); return vec3(m * p.xy, p.z); }
""")

lib("sdf/fractals.glsl", ["ops.glsl", "../noise/fbm.glsl", "../core/complex.glsl"],
    "Distance-estimated fractals (Mandelbulb-ish, Menger).", r"""
float sdf_mandelbulb(vec3 p, float power) {
    vec3 z = p;
    float dr = 1.0, r = 0.0;
    for (int i = 0; i < 6; ++i) {
        r = length(z);
        if (r > 2.0) break;
        float theta = acos(clamp(z.z / max(r, CORE_EPS), -1.0, 1.0)) * power;
        float phi   = atan(z.y, z.x) * power;
        float zr    = pow(r, power);
        dr = pow(r, power - 1.0) * power * dr + 1.0;
        z  = zr * vec3(sin(theta) * cos(phi), sin(theta) * sin(phi), cos(theta)) + p;
    }
    return 0.5 * log(max(r, CORE_EPS)) * r / max(dr, CORE_EPS);
}
float sdf_menger(vec3 p, int it) {
    float d = sdf_box(p, vec3(1.0));
    float s = 1.0;
    for (int i = 0; i < it; ++i) {
        vec3 a = mod(p * s, 2.0) - 1.0;
        s *= 3.0;
        vec3 r = abs(1.0 - 3.0 * abs(a));
        float c = (min(max(r.x, r.y), min(max(r.y, r.z), max(r.z, r.x))) - 1.0) / s;
        d = max(d, c);
    }
    return d;
}
""")

lib("sdf/raymarch.glsl",
    ["ops.glsl", "repetition.glsl", "deform.glsl", "fractals.glsl", "../core/coordinate.glsl"],
    "The scene SDF + sphere tracer + normal / AO / soft shadow.", r"""
float sdf_scene(vec3 p) {
    // a twisted, noise-displaced blob fused with a torus + a tiny fractal core
    vec3  q  = sdf_twist(p, 0.6);
    float a  = sdf_displace(sdf_sphere(q, 1.0), p, 0.06, 2.5);
    float b  = sdf_torus(sdf_bend(p, 0.15), vec2(1.6, 0.18));
    float c  = sdf_mandelbulb(p * 1.3, 8.0) / 1.3;
    return sdf_smin(sdf_smin(a, b, 0.25), c, 0.1);
}
vec3 sdf_normal(vec3 p) {
    const vec2 e = vec2(1.0, -1.0) * 5.0e-3;
    return core_safe_normalize(
        e.xyy * sdf_scene(p + e.xyy) + e.yyx * sdf_scene(p + e.yyx) +
        e.yxy * sdf_scene(p + e.yxy) + e.xxx * sdf_scene(p + e.xxx));
}
float sdf_ao(vec3 p, vec3 n) {
    float occ = 0.0, sca = 1.0;
    for (int i = 0; i < 5; ++i) {
        float h = 0.01 + 0.12 * float(i) / 4.0;
        occ += (h - sdf_scene(p + n * h)) * sca;
        sca *= 0.95;
    }
    return clamp(1.0 - 3.0 * occ, 0.0, 1.0);
}
float sdf_soft_shadow(vec3 ro, vec3 rd, float kSoft) {
    float res = 1.0, t = 0.02;
    for (int i = 0; i < 24; ++i) {
        float h = sdf_scene(ro + rd * t);
        res = min(res, kSoft * h / max(t, CORE_EPS));
        t  += clamp(h, 0.02, 0.3);
        if (res < 0.005 || t > 8.0) break;
    }
    return clamp(res, 0.0, 1.0);
}
bool sdf_raymarch(vec3 ro, vec3 rd, out float tHit, out vec3 pHit) {
    float t = 0.0;
    for (int i = 0; i < 96; ++i) {
        vec3  p = ro + rd * t;
        float d = sdf_scene(p);
        if (d < 1.0e-3) { tHit = t; pHit = p; return true; }
        t += d;
        if (t > 32.0) break;
    }
    tHit = t; pHit = ro + rd * t;
    return false;
}
""")

# --- volumetric -------------------------------------------------------------

lib("volumetric/extinction.glsl", ["../core/math.glsl"],
    "Beer-Lambert extinction helpers.", r"""
vec3  vol_beer_lambert(vec3 sigma, float dist) { return exp(-sigma * max(dist, 0.0)); }
float vol_extinction(float density, float scale) { return max(density * scale, 0.0); }
""")

lib("volumetric/fog.glsl", ["../noise/fbm.glsl", "extinction.glsl"],
    "Height fog + noisy ground fog.", r"""
float vol_height_fog(vec3 ro, vec3 rd, float dist, float density, float falloff) {
    float a = ro.y, b = ro.y + rd.y * dist;
    float fa = exp(-falloff * a), fb = exp(-falloff * b);
    float integral = abs(rd.y) > 1.0e-3 ? (fa - fb) / (falloff * rd.y) : fa * dist;
    return 1.0 - exp(-density * integral);
}
float vol_noise_fog(vec3 p, float t) {
    return core_saturate(0.5 + 0.5 * nz_fbm3(p * 0.5 + vec3(0.0, t * 0.05, 0.0), 4));
}
""")

lib("volumetric/godrays.glsl", ["../lighting/shadow.glsl", "fog.glsl"],
    "Screen-space-ish light shafts through the procedural shadow field.", r"""
float vol_godrays(vec3 ro, vec3 rd, vec3 sunDir, float dist) {
    float acc = 0.0;
    float dt  = dist / 12.0;
    for (int i = 0; i < 12; ++i) {
        vec3 p = ro + rd * (float(i) + 0.5) * dt;
        acc += lit_shadow_sample(p) * vol_noise_fog(p, 0.0);
    }
    float ph = max(dot(rd, sunDir), 0.0);
    return acc / 12.0 * ph * ph;
}
""")

lib("volumetric/media.glsl", ["fog.glsl", "../atmosphere/transmittance.glsl"],
    "Participating-media integration combining fog + atmospheric transmittance.", r"""
vec3 vol_participating_media(vec3 ro, vec3 rd, vec3 sceneColor, vec3 fogColor, vec3 sunDir, float dist) {
    float fog = vol_height_fog(ro, rd, dist, 0.04, 0.25);
    vec3  Tr  = atm_transmittance(max(ro.y, 0.0) * 0.001, max(rd.y, 0.05), max(dist, 0.1) * 0.01);
    vec3  inscatter = fogColor * fog * mix(0.6, 1.0, max(dot(rd, sunDir), 0.0));
    return mix(sceneColor, inscatter, fog) * mix(vec3(1.0), Tr, 0.25);
}
""")

# --- post -------------------------------------------------------------------

lib("post/bloom.glsl", ["../color/spaces.glsl"],
    "Bloom threshold + cheap separable-ish blur combine.", r"""
vec3 post_bloom_threshold(vec3 c, float knee) {
    float l  = core_luminance(c);
    float t  = max(l - knee, 0.0) / max(l, CORE_EPS);
    return c * t;
}
vec3 post_bloom_combine(vec3 scene, vec3 bloom, float intensity) { return scene + bloom * intensity; }
""")

lib("post/dof.glsl", ["../core/sampling.glsl"],
    "Depth-of-field circle-of-confusion + bokeh weight.", r"""
float post_coc(float depth, float focusDist, float aperture) {
    return clamp(aperture * abs(depth - focusDist) / max(depth, CORE_EPS), 0.0, 1.0);
}
float post_bokeh_weight(vec2 offset, float coc) {
    float r = length(offset) / max(coc, CORE_EPS);
    return smoothstep(1.0, 0.8, r);
}
""")

lib("post/motion_blur.glsl", ["../core/sampling.glsl"],
    "Velocity-vector motion blur accumulation weight.", r"""
float post_motion_weight(int i, int taps) { return 1.0 - abs(float(i) / float(max(taps - 1, 1)) - 0.5) * 2.0; }
vec2  post_motion_offset(vec2 velocity, int i, int taps) {
    return velocity * (float(i) / float(max(taps - 1, 1)) - 0.5);
}
""")

lib("post/chromatic.glsl", ["../color/spaces.glsl"],
    "Lateral chromatic aberration (per-channel UV offset toward the edge).", r"""
vec3 post_chromatic_offsets(vec2 uv, float amt) {
    vec2 dir = uv - 0.5;
    float r = dot(dir, dir);
    return vec3(-amt, 0.0, amt) * r;   // red/green/blue radial shifts
}
vec3 post_chromatic_apply(vec3 sceneR, vec3 sceneG, vec3 sceneB) {
    return vec3(sceneR.r, sceneG.g, sceneB.b);
}
""")

lib("post/grain.glsl", ["../noise/hash.glsl", "../color/dither.glsl"],
    "Animated film grain.", r"""
vec3 post_film_grain(vec3 c, vec2 frag, float t, float amt) {
    float g = nz_hash21(frag + fract(t) * 311.7) - 0.5;
    return c + g * amt + col_dither_value(frag) * amt * 0.25;
}
""")

lib("post/vignette.glsl", ["../core/math.glsl"],
    "Smooth radial vignette.", r"""
float post_vignette(vec2 uv, float strength, float radius) {
    vec2  d = (uv - 0.5) * 2.0;
    return mix(1.0, core_saturate(1.0 - dot(d, d) * strength), 1.0) * smoothstep(1.4 * radius, radius, length(d) * 0.0 + length(d));
}
""")

lib("post/lens.glsl", ["../core/math.glsl"],
    "Lens distortion + a cheap procedural lens flare.", r"""
vec2 post_lens_distort(vec2 uv, float k) {
    vec2 c = uv - 0.5;
    float r2 = dot(c, c);
    return 0.5 + c * (1.0 + k * r2);
}
vec3 post_lens_flare(vec2 uv, vec2 sunUV, vec3 tint) {
    vec3 flare = vec3(0.0);
    for (int i = 1; i <= 4; ++i) {
        vec2 p = mix(uv, sunUV, 1.0 - float(i) * 0.35);
        float d = length(uv - p);
        flare += tint / float(i) * smoothstep(0.25, 0.0, d) * 0.15;
    }
    return flare;
}
""")

lib("post/composite.glsl",
    ["bloom.glsl", "dof.glsl", "motion_blur.glsl", "chromatic.glsl", "grain.glsl",
     "vignette.glsl", "lens.glsl", "../color/tonemap.glsl", "../color/grading.glsl"],
    "The post pipeline: bloom -> grade -> tonemap -> vignette -> chromatic -> grain.", r"""
vec3 post_composite(vec3 hdr, vec2 uv, vec2 frag, float t) {
    vec3 bloom = post_bloom_threshold(hdr, 1.0);
    vec3 c     = post_bloom_combine(hdr, bloom, 0.35);

    c = col_grade_cinematic(c);
    c = col_tonemap_aces(c);

    // a touch of chromatic aberration toward the edges
    vec3 off = post_chromatic_offsets(uv, 0.004);
    c *= mix(vec3(1.0), 1.0 + off.rgb * 4.0, 0.5);

    c *= post_vignette(uv, 0.55, 0.95);
    c  = post_film_grain(c, frag, t, 0.03);
    return c;
}
""")

# --- camera -----------------------------------------------------------------

lib("camera/lens_model.glsl", ["../core/math.glsl", "../core/quaternion.glsl"],
    "Camera lens models: pinhole + fisheye ray generation.", r"""
vec3 cam_pinhole_ray(vec2 ndc, vec3 fwd, vec3 right, vec3 up, float fovTan) {
    return core_safe_normalize(fwd + (ndc.x * right + ndc.y * up) * fovTan);
}
vec3 cam_fisheye_ray(vec2 ndc, vec3 fwd, vec3 right, vec3 up) {
    float r = length(ndc);
    float theta = r * CORE_HALF_PI;
    vec2 dir2d = r > CORE_EPS ? ndc / r : vec2(1.0, 0.0);
    return core_safe_normalize(fwd * cos(theta) + (dir2d.x * right + dir2d.y * up) * sin(theta));
}
""")

lib("camera/orbit.glsl", ["lens_model.glsl"],
    "Orbit camera: angle -> (ray origin, ray direction) for a screen point.", r"""
void cam_orbit(vec2 ndc, float angle, out vec3 ro, out vec3 rd) {
    float radius = 4.0, height = 1.4;
    ro = vec3(sin(angle) * radius, height, cos(angle) * radius);
    vec3 target = vec3(0.0, 0.0, 0.0);
    vec3 fwd    = core_safe_normalize(target - ro);
    vec3 right  = core_safe_normalize(cross(fwd, vec3(0.0, 1.0, 0.0)));
    vec3 up     = cross(right, fwd);
    rd = cam_pinhole_ray(ndc, fwd, right, up, 0.8);
}
""")

# --- geometry (vertex-stage helpers) ----------------------------------------

lib("geometry/transforms.glsl", ["../core/math.glsl", "../core/quaternion.glsl"],
    "Vertex transforms: object spin, billboard, normal handling.", r"""
vec3 geo_spin(vec3 p, float t)        { return core_quat_rotate(core_quat_axis_angle(vec3(0.3, 1.0, 0.1), t), p); }
vec3 geo_billboard(vec2 corner, vec3 right, vec3 up) { return corner.x * right + corner.y * up; }
vec3 geo_object_normal(vec3 p)        { return core_safe_normalize(p); }
""")

lib("geometry/displacement.glsl", ["../noise/fbm.glsl", "transforms.glsl"],
    "Procedural vertex displacement along the normal.", r"""
vec3 geo_displace(vec3 p, vec3 n, float amt, float freq, float t) {
    float h = nz_fbm3(p * freq + vec3(0.0, 0.0, t * 0.1), 5);
    return p + n * amt * h;
}
""")

lib("geometry/wave.glsl", ["../core/constants.glsl", "transforms.glsl"],
    "Gerstner-style traveling waves for the vertex stage.", r"""
vec3 geo_gerstner(vec3 p, vec2 dir, float amp, float wavelength, float speed, float t) {
    float k = CORE_TAU / max(wavelength, CORE_EPS);
    float f = k * (dot(normalize(dir), p.xz)) - speed * t;
    return p + vec3(dir.x * amp * cos(f), amp * sin(f), dir.y * amp * cos(f));
}
""")

# --- scene (top composition layer) ------------------------------------------

lib("scene/material_library.glsl",
    ["../brdf/material.glsl", "../noise/fbm.glsl", "../noise/domain_warp.glsl",
     "../color/palette.glsl", "../color/spaces.glsl"],
    "A small library of concrete procedural materials built on the BRDF lobes.", r"""
BrdfSurface scene_mat_rock(vec3 p) {
    BrdfSurface s = brdf_default_surface();
    float n = nz_fbm3(p * 2.0, 5);
    s.albedo    = col_srgb_to_linear(mix(vec3(0.32, 0.28, 0.24), vec3(0.55, 0.5, 0.45), n * 0.5 + 0.5));
    s.roughness = clamp(0.6 + 0.3 * n, 0.2, 0.95);
    s.metallic  = 0.0;
    return s;
}
BrdfSurface scene_mat_metal(vec3 p) {
    BrdfSurface s = brdf_default_surface();
    s.albedo    = col_palette_default(0.15 + 0.1 * nz_fbm3(p, 3));
    s.metallic  = 1.0;
    s.roughness = clamp(0.15 + 0.2 * nz_fbm3(p * 6.0, 4), 0.05, 0.6);
    s.clearcoat = 0.4;
    return s;
}
BrdfSurface scene_mat_ice(vec3 p) {
    BrdfSurface s = brdf_default_surface();
    s.albedo      = col_palette_ice(0.4 + 0.2 * nz_fbm3(nz_warp3(p, 0.3), 4));
    s.roughness   = 0.12;
    s.subsurface  = 0.6;
    s.iridescence = 0.3;
    return s;
}
BrdfSurface scene_mat_lava(vec3 p) {
    BrdfSurface s = brdf_default_surface();
    float heat = core_saturate(0.5 + 0.5 * nz_fbm3(p * 3.0, 5));
    s.albedo    = col_palette_fire(heat) * (0.5 + heat);
    s.roughness = 0.5;
    return s;
}
BrdfSurface scene_blend_material(vec3 p, vec3 n) {
    float w = core_saturate(0.5 + 0.5 * nz_fbm3(p * 1.3, 4));
    BrdfSurface a = (n.y > 0.3) ? scene_mat_rock(p) : scene_mat_metal(p);
    BrdfSurface b = (p.y > 0.0) ? scene_mat_ice(p)  : scene_mat_lava(p);
    BrdfSurface s = a;
    s.albedo    = mix(a.albedo, b.albedo, w * 0.4);
    s.roughness = mix(a.roughness, b.roughness, w * 0.4);
    s.metallic  = mix(a.metallic, b.metallic, w * 0.4);
    return s;
}
""")

lib("scene/terrain.glsl",
    ["../sdf/raymarch.glsl", "material_library.glsl", "../noise/value.glsl"],
    "Trace the procedural body and resolve its surface material.", r"""
bool scene_trace_planet(vec3 ro, vec3 rd, out float dist, out vec3 pHit, out vec3 nHit) {
    bool hit = sdf_raymarch(ro, rd, dist, pHit);
    nHit = hit ? sdf_normal(pHit) : -rd;
    return hit;
}
BrdfSurface scene_planet_material(vec3 pHit, vec3 nHit) {
    BrdfSurface s = scene_blend_material(pHit, nHit);
    // micro-variation from value noise so neighbouring texels differ
    s.roughness = clamp(s.roughness + 0.05 * nz_value3(pHit * 16.0), 0.03, 0.98);
    return s;
}
""")

lib("scene/atmosphere_pass.glsl",
    ["../atmosphere/sky.glsl", "../atmosphere/clouds.glsl", "../atmosphere/aurora.glsl",
     "../atmosphere/stars.glsl", "../volumetric/media.glsl", "../volumetric/godrays.glsl"],
    "Sky + clouds + aurora + stars, plus distance fog / godrays applied to the scene.", r"""
vec3 scene_sun_dir(float t) { return core_safe_normalize(vec3(cos(t * 0.2) * 0.6, 0.35 + 0.2 * sin(t * 0.13), sin(t * 0.2) * 0.6)); }
vec3 scene_sky_color(vec3 rd, float t) {
    vec3 sunDir = scene_sun_dir(t);
    vec3 sky    = atm_sky(rd, sunDir);
    sky += atm_starfield(rd, t);
    sky += atm_aurora(rd, t);
    vec4 cl = atm_clouds(rd * 4.0 + vec3(0.0, 2.0, 0.0), rd, sunDir, t);
    return mix(sky, cl.rgb, cl.a);
}
vec3 scene_apply_volumetrics(vec3 color, vec3 ro, vec3 rd, float dist, float t) {
    vec3 sunDir = scene_sun_dir(t);
    vec3 fogCol = atm_sky(rd, sunDir) * 0.6;
    vec3 c = vol_participating_media(ro, rd, color, fogCol, sunDir, dist);
    c += vol_godrays(ro, rd, sunDir, min(dist, 16.0)) * col_blackbody(5200.0) * 0.15;
    return c;
}
""")

lib("scene/lighting_pass.glsl",
    ["../lighting/punctual.glsl", "../lighting/ibl.glsl", "../lighting/area.glsl",
     "../lighting/ssao.glsl", "../lighting/ssr.glsl", "../lighting/gi.glsl",
     "../sdf/raymarch.glsl", "material_library.glsl"],
    "Shade a surface point: direct + IBL + GI + AO, with a soft-shadowed sun.", r"""
vec3 scene_shade(BrdfSurface s, vec3 pHit, vec3 nHit, vec3 v, float t) {
    vec3 sunDir   = core_safe_normalize(vec3(cos(t * 0.2) * 0.6, 0.35 + 0.2 * sin(t * 0.13), sin(t * 0.2) * 0.6));
    vec3 sunCol   = col_srgb_to_linear(vec3(1.0, 0.96, 0.9)) * 3.0;

    float shadow  = sdf_soft_shadow(pHit + nHit * 2.0e-3, sunDir, 12.0);
    float ao      = sdf_ao(pHit, nHit) * lit_ssao(pHit, nHit, 0.3) * lit_micro_ao(pHit);

    vec3 f0       = mix(s.f0, s.albedo, s.metallic);

    vec3 direct   = lit_directional(s, nHit, v, -sunDir, sunCol) * shadow;
    direct       += lit_point(s, nHit, v, pHit, vec3(2.0, 3.0, -1.0), vec3(1.0, 0.4, 0.2) * 4.0, 8.0);
    direct       += lit_sphere_light(nHit, v, pHit, vec3(-3.0, 2.5, 2.0), 0.6, vec3(0.3, 0.5, 1.0) * 2.0, s.roughness, f0);

    vec3 ambient  = lit_ibl_diffuse(nHit, s.albedo * (1.0 - s.metallic))
                  + lit_ibl_specular(nHit, v, f0, s.roughness)
                  + lit_gi_irradiance(pHit, nHit) * s.albedo * 0.5;

    vec3 color    = direct + ambient * ao;
    color         = lit_ssr(nHit, v, color, s.roughness);
    return color;
}
""")

lib("scene/post_pass.glsl", ["../post/composite.glsl", "../post/lens.glsl"],
    "Final post: lens distortion -> composite pipeline -> flare.", r"""
vec3 scene_post(vec3 hdr, vec2 uv, float t) {
    vec2 frag = uv * vec2(1280.0, 720.0);   // synthetic fragcoord for grain/dither
    vec3 c    = post_composite(hdr, uv, frag, t);
    c += post_lens_flare(uv, vec2(0.7, 0.65), vec3(1.0, 0.85, 0.6));
    return c;
}
""")

lib("scene/render.glsl",
    ["terrain.glsl", "atmosphere_pass.glsl", "lighting_pass.glsl", "post_pass.glsl",
     "../camera/orbit.glsl", "../core/coordinate.glsl"],
    "Top-level frame composition: camera -> raymarch -> shade/sky -> volumetrics -> post.", r"""
vec3 scene_render(vec2 uv, float t) {
    vec2 ndc = uv * 2.0 - 1.0;

    vec3 ro, rd;
    cam_orbit(ndc, t * 0.1, ro, rd);

    float dist; vec3 pHit, nHit;
    bool hit = scene_trace_planet(ro, rd, dist, pHit, nHit);

    vec3 color;
    if (hit) {
        BrdfSurface surf = scene_planet_material(pHit, nHit);
        color = scene_shade(surf, pHit, nHit, -rd, t);
    } else {
        color = scene_sky_color(rd, t);
    }

    color = scene_apply_volumetrics(color, ro, rd, hit ? dist : 48.0, t);
    color = scene_post(color, uv, t);
    return color;
}
""")


# ---------------------------------------------------------------------------
# _engine.glsl — pulls in every library module (topological-ish order).

ENGINE_ORDER = [m[0] for m in LIB]   # LIB is already declared in dependency order


def build_engine():
    lines = [
        "// aurora_engine — the engine shader library, all in one include.",
        "//",
        "// Including this file pulls in EVERY module under lib/ (header guards make",
        "// the order irrelevant for correctness). The hero shader demo.frag includes",
        "// it, so launching the demo compiles the whole library.",
        "//",
        "// Generated by generate.py — do not edit by hand.",
        "",
        "#ifndef LIB_ENGINE_GLSL_",
        "#define LIB_ENGINE_GLSL_",
        "",
    ]
    for path in ENGINE_ORDER:
        lines.append('#include "{}"'.format(path))
    lines += ["", "#endif // LIB_ENGINE_GLSL_", ""]
    return "\n".join(lines)


# ---------------------------------------------------------------------------
# demo.vert / demo.frag

DEMO_VERT = r"""#version 450

// aurora_engine — hero shader, vertex stage.
// Uses the geometry/ helpers (procedural spin + displacement + waves), which
// transitively pull in core/ and noise/. The fullscreen quad is just passed
// through to the fragment stage; the displacement maths runs so the geometry
// library is genuinely exercised.

#include "lib/geometry/transforms.glsl"
#include "lib/geometry/displacement.glsl"
#include "lib/geometry/wave.glsl"

layout(location = 0) in vec2 inPosition;
layout(location = 1) in vec3 inColor;

layout(location = 0) out vec2 fragUV;
layout(location = 1) out vec3 fragColor;

layout(push_constant) uniform PushConstants {
    float time;
} pc;

void main() {
    vec3 p  = vec3(inPosition, 0.0);
    vec3 n  = geo_object_normal(vec3(inPosition, 1.0));
    p       = geo_spin(p, pc.time * 0.0);                    // identity at amp 0, keeps the call alive
    p       = geo_displace(p, n, 0.0, 3.0, pc.time);
    p       = geo_gerstner(p, vec2(1.0, 0.3), 0.0, 1.2, 1.0, pc.time);

    gl_Position = vec4(p.xy, 0.0, 1.0);
    fragUV      = inPosition * 0.5 + 0.5;
    fragColor   = inColor;
}
"""

DEMO_FRAG = r"""#version 450

// aurora_engine — hero shader, fragment stage.
//
// This is the "real big beautiful shader": it includes lib/_engine.glsl (the
// whole engine library — PBR BRDF lobes, analytic IBL/GI, atmospheric
// scattering, clouds, aurora, starfield, SDF raymarching, volumetrics, and a
// full post pipeline) and renders a procedurally-lit body via scene_render().
//
// Every module under lib/ is compiled in through _engine.glsl, so launching
// this scenario from the app exercises the entire dependency graph.

#include "lib/_engine.glsl"

layout(location = 0) in vec2 fragUV;
layout(location = 1) in vec3 fragColor;
layout(location = 0) out vec4 outColor;

layout(push_constant) uniform PushConstants {
    float time;
} pc;

void main() {
    vec3 col = scene_render(fragUV, pc.time);
    col = mix(col, fragColor, 0.02);          // faint tint from the vertex colour
    outColor = vec4(col, 1.0);
}
"""


# ---------------------------------------------------------------------------
# materials/ — N "family"-grouped permutation root shaders.

def member_dir(gid):
    return "m{:03d}".format(gid)


def family_base(fam):
    """families/<fam>/base.glsl — reuses a slice of the engine library."""
    body = r"""
// Family base for "{fam}" materials. Concrete members inherit this and add a
// private detail chain on top.
vec3 {fam}_base_albedo(vec3 p) {{
    float n = nz_fbm3(p * 1.7 + {seed}.0, 5);
    return col_srgb_to_linear(col_palette_default({hue} + 0.12 * n));
}}
BrdfSurface {fam}_base_surface(vec3 p, vec3 n) {{
    BrdfSurface s = brdf_default_surface();
    s.albedo    = {fam}_base_albedo(p);
    s.roughness = clamp(0.45 + 0.25 * nz_fbm3(nz_warp3(p, 0.3), 4), 0.06, 0.95);
    s.metallic  = {metal};
    return s;
}}
""".format(
        fam=fam,
        seed=(abs(hash(fam)) % 97),
        hue=round(((abs(hash(fam)) % 360) / 360.0), 3),
        metal=("1.0" if fam in ("copper", "bronze", "hematite", "cobalt") else "0.0"),
    )
    return glsl_module(
        "materials/families/{}/base.glsl".format(fam),
        ["../../../lib/brdf/material.glsl",
         "../../../lib/noise/fbm.glsl",
         "../../../lib/noise/domain_warp.glsl",
         "../../../lib/color/palette.glsl",
         "../../../lib/color/spaces.glsl"],
        body,
        header='Family base for the "{}" material set.'.format(fam),
    )


def member_files(fam, gid, idx):
    """Returns list of (relpath, text) for one material member + its private chain."""
    mdir = "materials/families/{}/{}".format(fam, member_dir(gid))
    out = []

    # detail_micro.glsl — the private leaf. change.txt points at gid 0's copy.
    out.append((
        "{}/detail_micro.glsl".format(mdir),
        glsl_module(
            "{}/detail_micro.glsl".format(mdir),
            ["../../../../lib/noise/hash.glsl"],
            r"""
// Private micro-detail for {fam} member {gid}. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_{gid:03d}.frag.
float {fam}_{idx}_microdetail(vec3 p) {{
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}}
""".format(fam=fam, gid=gid, idx=idx),
            header="Private micro-detail leaf — {} #{}.".format(fam, gid),
        ),
    ))

    # detail_surface.glsl — depends on the micro leaf + a noise module.
    out.append((
        "{}/detail_surface.glsl".format(mdir),
        glsl_module(
            "{}/detail_surface.glsl".format(mdir),
            ["detail_micro.glsl", "../../../../lib/noise/domain_warp.glsl"],
            r"""
// Private surface detail for {fam} member {gid}: warps a noise field and
// folds in the micro-detail leaf.
float {fam}_{idx}_surfacedetail(vec3 p) {{
    vec3 q = nz_warp3(p * 1.5, 0.35);
    return 0.6 * nz_fbm3(q, 5) + 0.4 * {fam}_{idx}_microdetail(q);
}}
""".format(fam=fam, gid=gid, idx=idx),
            header="Private surface detail — {} #{}.".format(fam, gid),
        ),
    ))

    # material.glsl — combines the family base with the private detail.
    out.append((
        "{}/material.glsl".format(mdir),
        glsl_module(
            "{}/material.glsl".format(mdir),
            ["../base.glsl", "detail_surface.glsl"],
            r"""
// Concrete material: {fam} #{gid}. Inherits the family base surface and
// perturbs it with this member's private detail chain.
BrdfSurface {fam}_{idx}_material(vec3 p, vec3 n) {{
    BrdfSurface s = {fam}_base_surface(p, n);
    float d = {fam}_{idx}_surfacedetail(p);
    s.albedo    *= 0.85 + 0.3 * (d * 0.5 + 0.5);
    s.roughness  = clamp(s.roughness + 0.15 * d, 0.04, 0.98);
    s.clearcoat  = max(s.clearcoat, 0.2 * core_saturate(d));
    return s;
}}
""".format(fam=fam, gid=gid, idx=idx),
            header="Concrete material — {} #{}.".format(fam, gid),
        ),
    ))

    # mat_<gid>.frag — the renderable root shader for this material.
    rel = "../lib"  # from materials/ -> ../lib ... but the frag is at materials/mat_xxx.frag
    frag = r"""#version 450

// aurora_engine — material permutation root #{gid:03d} (family "{fam}").
//
// One of {total} sibling root shaders. It reuses a slice of the engine library
// (lib/brdf, lib/noise, lib/color) plus this material's family base and its
// private detail chain. Editing this material's private leaf
// (materials/families/{fam}/{mdir}/detail_micro.glsl) invalidates only THIS root.

#include "families/{fam}/{mdirname}/material.glsl"
#include "../lib/lighting/punctual.glsl"
#include "../lib/lighting/ibl.glsl"
#include "../lib/color/grading.glsl"

layout(location = 0) in vec2 fragUV;
layout(location = 1) in vec3 fragColor;
layout(location = 0) out vec4 outColor;

layout(push_constant) uniform PushConstants {{
    float time;
}} pc;

void main() {{
    vec3 p = vec3(fragUV * 2.0 - 1.0, 0.0);
    vec3 n = vec3(0.0, 0.0, 1.0);
    vec3 v = vec3(0.0, 0.0, 1.0);
    vec3 lightDir = normalize(vec3(sin(pc.time) * 0.5, -0.4, -0.7));

    BrdfSurface s = {fam}_{idx}_material(p, n);

    vec3 col  = lit_directional(s, n, v, lightDir, vec3(2.5));
    col      += lit_ibl_diffuse(n, s.albedo) * 0.4;
    col      += lit_ibl_specular(n, v, mix(s.f0, s.albedo, s.metallic), s.roughness);
    col       = col_grade_cinematic(col);

    outColor = vec4(mix(col, fragColor, 0.03), 1.0);
}}
""".format(
        gid=gid, fam=fam, total=FAMILIES * MEMBERS,
        mdir=member_dir(gid), mdirname=member_dir(gid), idx=idx,
    )
    out.append(("materials/mat_{:03d}.frag".format(gid), frag))
    return out


# ---------------------------------------------------------------------------
# README + change.txt

def readme_text(total_roots, total_files):
    return textwrap.dedent("""\
        # aurora_engine — large layered-engine invalidation scenario

        A deliberately large, realistically-structured shader codebase used to
        exercise the dependency-graph invalidation strategies. It is the case
        where **DAG+BFS wins**: editing one private detail file touches exactly
        one root shader out of {roots}.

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
          materials/              {roots_minus2} material-permutation root shaders, grouped
                                  into {fams} "families" of {members}. Each material:
                                    materials/mat_<id>.frag
                                      └─ families/<fam>/<mNNN>/material.glsl
                                           ├─ families/<fam>/base.glsl   (shared by the family)
                                           │    └─ lib/brdf, lib/noise, lib/color slice
                                           └─ <mNNN>/detail_surface.glsl
                                                └─ <mNNN>/detail_micro.glsl  ← private leaf
                                  Each mat_*.frag also pulls a small lib/lighting + lib/color slice.
          change.txt              -> materials/families/{fam0}/m000/detail_micro.glsl
        ```

        Roots seen by the benchmark (`.vert`/`.frag`, recursive): **{roots}**
        (`demo.vert`, `demo.frag`, and `mat_000.frag` .. `mat_{last:03d}.frag`).
        Total files: ~{files}.

        ## Why DAG+BFS wins here

        `change.txt` points at `families/{fam0}/m000/detail_micro.glsl` — a private
        leaf. Its reverse cone is just

            detail_micro.glsl  ←  detail_surface.glsl  ←  material.glsl  ←  mat_000.frag

        so **DAG+BFS** does a 4-node reverse BFS and returns `{{mat_000.frag}}` —
        `affected = 1`, i.e. one pipeline rebuild.

        **Naive** ignores the change and returns every root — `affected = {roots}`,
        i.e. {roots} pipeline rebuilds (≈ {roots}×`vkCreateGraphicsPipelines`).

        **Hash** re-reads every root's include cone from disk on every event — by far
        the slowest decision here (hundreds of files × open/read), `affected = 0` in
        steady state.

        Other instructive edits (not the default):
        - `families/{fam0}/base.glsl` → DAG+BFS `affected = {members}` (one family), Naive `{roots}`.
        - `lib/brdf/material.glsl`     → DAG+BFS `affected` = everything that uses the BRDF
          (the demo + every material) — here DAG+BFS and Naive converge, which is the
          honest "wide blast radius" case.

        ## Regenerating

        `python3 generate.py` (idempotent). Tune `FAMILIES` / `MEMBERS` at the top of
        the script to scale the scenario up or down.
        """).format(
            roots=total_roots,
            roots_minus2=total_roots - 2,
            fams=FAMILIES,
            members=MEMBERS,
            last=FAMILIES * MEMBERS - 1,
            files=total_files,
            fam0=FAMILY_NAMES[0],
        )


CHANGE_TXT = textwrap.dedent("""\
    # The "modified" file for the invalidation benchmark.
    #
    # This is a PRIVATE detail leaf of exactly one material (family "{fam0}", member 0).
    # Reverse include cone:
    #     detail_micro.glsl  <-  detail_surface.glsl  <-  material.glsl  <-  mat_000.frag
    #
    #   DagBfs: 4-node reverse BFS  -> affected = 1   ({{mat_000.frag}})
    #   Naive : returns every root  -> affected = {roots} (one PSO rebuild each)
    #   Hash  : re-reads every root's cone from disk -> affected = 0 in steady state
    #
    # This is the scenario where DAG+BFS algorithmically beats Naive: hundreds of
    # roots, a private edit whose blast radius is a single root.
    materials/families/{fam0}/m000/detail_micro.glsl
    """)


# ---------------------------------------------------------------------------
# Materialize.

def clean_dir():
    keep = {"generate.py"}
    for name in os.listdir(HERE):
        if name in keep:
            continue
        full = os.path.join(HERE, name)
        if os.path.isdir(full):
            shutil.rmtree(full)
        else:
            os.remove(full)


def main():
    clean_dir()

    # lib/ modules
    for relpath, includes, header, body in LIB:
        write_file("lib/" + relpath, glsl_module(relpath, includes, body, header))
    write_file("lib/_engine.glsl", build_engine())

    # hero shader
    write_file("demo.vert", DEMO_VERT)
    write_file("demo.frag", DEMO_FRAG)

    # materials/
    gid = 0
    n_files = 0
    for fam in FAMILY_NAMES:
        write_file("materials/families/{}/base.glsl".format(fam), family_base(fam))
        n_files += 1
        for idx in range(MEMBERS):
            for relpath, text in member_files(fam, gid, idx):
                write_file(relpath, text)
                n_files += 1
            gid += 1

    total_roots = FAMILIES * MEMBERS + 2          # + demo.vert + demo.frag
    total_files = n_files + len(LIB) + 3          # materials + lib + (_engine, demo.vert, demo.frag)
    total_files += 3                              # README, change.txt, generate.py

    write_file("change.txt", CHANGE_TXT.format(fam0=FAMILY_NAMES[0], roots=total_roots))
    write_file("README.md", readme_text(total_roots, total_files))

    print("aurora_engine generated:")
    print("  families       :", FAMILIES, "x", MEMBERS, "=", FAMILIES * MEMBERS, "material roots")
    print("  roots (bench)  :", total_roots, "(demo.vert, demo.frag, mat_000..mat_{:03d})".format(FAMILIES * MEMBERS - 1))
    print("  lib modules    :", len(LIB), "(+ _engine.glsl)")
    print("  files (approx) :", total_files)
    print("  change.txt     -> materials/families/{}/m000/detail_micro.glsl".format(FAMILY_NAMES[0]))


if __name__ == "__main__":
    main()
