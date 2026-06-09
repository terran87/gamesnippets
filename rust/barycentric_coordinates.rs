// Point inside triangle / interpolate heights
Vec3 barycentric(Vec3 p, Vec3 a, Vec3 b, Vec3 c) {
    Vec3 v0 = b-a, v1 = c-a, v2 = p-a;
    f32 d00=dot(v0,v0), d01=dot(v0,v1), d11=dot(v1,v1), d20=dot(v2,v0), d21=dot(v2,v1);
    f32 denom = d00*d11 - d01*d01;
    f32 v = (d11*d20 - d01*d21) / denom;
    f32 w = (d00*d21 - d01*d20) / denom;
    return {1-v-w, v, w};  // <-- interpolate: u*a + v*b + w*c
}
