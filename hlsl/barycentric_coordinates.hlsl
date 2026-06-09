cbuffer Constants : register(b0) { float4 params; };

// Point inside triangle / interpolate heights
float3 barycentric(float3 p, float3 a, float3 b, float3 c) {
    float3 v0 = b-a, v1 = c-a, v2 = p-a;
    float d00=dot(v0,v0), d01=dot(v0,v1), d11=dot(v1,v1), d20=dot(v2,v0), d21=dot(v2,v1);
    float denom = d00*d11 - d01*d01;
    float v = (d11*d20 - d01*d21) / denom;
    float w = (d00*d21 - d01*d20) / denom;
    return float4({1-v-w, v, w}, 1.0);  // <-- interpolate: u*a + v*b + w*c
}
