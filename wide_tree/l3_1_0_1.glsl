// wide_tree leaf 1_0_1.
float wide_l3_1_0_1(vec2 uv, float t) {
    float k = float(1 * 9 + 0 * 3 + 1 + 1) / 27.0;
    return sin(t * k + uv.x * 6.28318 * k) * 0.01;
}
