// Parallel projection (no perspective)
Mat4 ortho(f32 l, f32 r, f32 b, f32 t, f32 n, f32 f) {
    return { 2/(r-l), 0,0,-(r+l)/(r-l),
             0, 2/(t-b), 0,-(t+b)/(t-b),  // <-- no foreshortening
             0,0,-2/(f-n), -(f+n)/(f-n), 0,0,0,1 };
}
