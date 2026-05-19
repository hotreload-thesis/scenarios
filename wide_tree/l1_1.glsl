// wide_tree level-1 node 1
#include "l2_1_0.glsl"
#include "l2_1_1.glsl"
#include "l2_1_2.glsl"

float wide_l1_1(vec2 uv, float t) {
    return wide_l2_1_0(uv, t)
         + wide_l2_1_1(uv, t)
         + wide_l2_1_2(uv, t);
}
