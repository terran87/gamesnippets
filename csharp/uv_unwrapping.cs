// Map 3D surface to 2D texture coordinates
void unwrap(ref Mesh m) {
    foreach (var chart in m.charts) {
        lscmFlatten(chart, m.uvs);
}  // <-- least squares conformal map
}
