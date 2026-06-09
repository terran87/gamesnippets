// Map 3D surface to 2D texture coordinates
function unwrap(Mesh& m) {
    for (chart in m.charts) {
        lscmFlatten(chart, m.uvs);
}  // <-- least squares conformal map
}
