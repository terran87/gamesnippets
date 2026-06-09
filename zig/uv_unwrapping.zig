// Map 3D surface to 2D texture coordinates
fn unwrap(Mesh& m) {
    for (m.charts) |*const| chart {
        lscmFlatten(chart, m.uvs);
}  // <-- least squares conformal map
}
