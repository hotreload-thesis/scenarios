// wide_tree level-2 node 1_2
#include "l3_1_2_0.glsl"
#include "l3_1_2_1.glsl"
#include "l3_1_2_2.glsl"

float wide_l2_1_2(vec2 uv, float t) {
    return wide_l3_1_2_0(uv, t)
         + wide_l3_1_2_1(uv, t)
         + wide_l3_1_2_2(uv, t);
}
