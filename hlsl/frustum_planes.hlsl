cbuffer Constants : register(b0) { float4 params; };

// Extract 6 planes from view-projection matrix
void extractFrustum(mat4 vp, Plane planes[6]) {
    planes[0] = planeFromRow(vp, 3, 0); // left
    planes[1] = planeFromRow(vp, 3, 1); // right  <-- for culling
    // ... top, bottom, near, far
}
