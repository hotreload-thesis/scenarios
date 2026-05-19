// wide_tree leaf 2_1_2.
float wide_l3_2_1_2(vec2 uv, float t) {
    float k = float(2 * 9 + 1 * 3 + 2 + 1) / 27.0;
    return sin(t * k + uv.x * 6.28318 * k) * 0.01;
}
