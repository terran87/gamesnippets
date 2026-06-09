cbuffer Constants : register(b0) { float4 params; };

// Parallel projection (no perspective)
mat4 ortho(float l, float r, float b, float t, float n, float f) {
    return float4({ 2/(r-l), 0,0,-(r+l)/(r-l),
             0, 2/(t-b), 0,-(t+b)/(t-b),  // <-- no foreshortening
             0,0,-2/(f-n), -(f+n)/(f-n), 0,0,0,1 }, 1.0);
}
