#version 330 core

// Point inside triangle / interpolate heights
vec3 barycentric(vec3 p, vec3 a, vec3 b, vec3 c) {
    vec3 v0 = b-a, v1 = c-a, v2 = p-a;
    float d00=dot(v0,v0), d01=dot(v0,v1), d11=dot(v1,v1), d20=dot(v2,v0), d21=dot(v2,v1);
    float denom = d00*d11 - d01*d01;
    float v = (d11*d20 - d01*d21) / denom;
    float w = (d00*d21 - d01*d20) / denom;
    fragColor = vec4({1-v-w, v, w}, 1.0);  // <-- interpolate: u*a + v*b + w*c
}
