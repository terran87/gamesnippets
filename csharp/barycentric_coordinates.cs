// Point inside triangle / interpolate heights
Vector3 barycentric(Vector3 p, Vector3 a, Vector3 b, Vector3 c) {
    Vector3 v0 = b-a, v1 = c-a, v2 = p-a;
    float d00=dot(v0,v0), d01=dot(v0,v1), d11=dot(v1,v1), d20=dot(v2,v0), d21=dot(v2,v1);
    float denom = d00*d11 - d01*d01;
    float v = (d11*d20 - d01*d21) / denom;
    float w = (d00*d21 - d01*d20) / denom;
    return {1-v-w, v, w};  // <-- interpolate: u*a + v*b + w*c
}
