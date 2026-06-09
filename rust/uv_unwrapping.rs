// Map 3D surface to 2D texture coordinates
fn unwrap(&mut Mesh m) {
    for chart in &mut m.charts {
        lscmFlatten(chart, m.uvs);
}  // <-- least squares conformal map
}
