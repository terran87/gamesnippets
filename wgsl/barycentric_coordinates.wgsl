@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Point inside triangle / interpolate heights
vec3<f32> barycentric(vec3<f32> p, vec3<f32> a, vec3<f32> b, vec3<f32> c) {
    vec3<f32> v0 = b-a, v1 = c-a, v2 = p-a;
    f32 d00=dot(v0,v0), d01=dot(v0,v1), d11=dot(v1,v1), d20=dot(v2,v0), d21=dot(v2,v1);
    f32 denom = d00*d11 - d01*d01;
    f32 v = (d11*d20 - d01*d21) / denom;
    f32 w = (d00*d21 - d01*d20) / denom;
    return {1-v-w, v, w};  // <-- interpolate: u*a + v*b + w*c
}
