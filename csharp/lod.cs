// Pick mesh detail by distance to camera
Mesh selectLOD(ref Object o, float dist) {
    if (dist < 20) return o.lod0;
    if (dist < 80) return o.lod1;
    return o.lod2;  // <-- fewer triangles far away
}
