// fan_out leaf 11 — small additive contribution.
float fan_h11(vec2 uv, float t) {
    float k = float(11 + 1) * 0.05;
    return sin(t + uv.x * k * 6.28318 + uv.y * k * 3.14159) * 0.05;
}
