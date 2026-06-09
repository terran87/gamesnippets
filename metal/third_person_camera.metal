#include <metal_stdlib>
using namespace metal;

// Camera behind and above target
void updateThirdPerson(Camera& c, Entity& target) {
    float3 offset = target.rot * float3(0, 2, -5);
    c.pos = target.pos + offset;
    c.view = lookAt(c.pos, target.pos + float3(0,1,0), up);  // <-- orbit offset
}
