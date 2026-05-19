// wide_tree level-2 node 1_1
#include "l3_1_1_0.glsl"
#include "l3_1_1_1.glsl"
#include "l3_1_1_2.glsl"

float wide_l2_1_1(vec2 uv, float t) {
    return wide_l3_1_1_0(uv, t)
         + wide_l3_1_1_1(uv, t)
         + wide_l3_1_1_2(uv, t);
}
