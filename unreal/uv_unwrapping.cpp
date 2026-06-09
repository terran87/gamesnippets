// Map 3D surface to 2D texture coordinates
void Uunwrap::Run(Mesh& m) {
    for (auto& chart : m.charts) {
        lscmFlatten(chart, m.uvs);
}  // <-- least squares conformal map
}
