// Pick mesh detail by distance to camera
&mut Mesh selectLOD(&mut Object o, f32 dist) {
    if (dist < 20) return o.lod0;
    if (dist < 80) return o.lod1;
    return o.lod2;  // <-- fewer triangles far away
}
