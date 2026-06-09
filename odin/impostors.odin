// Distant objects use billboard snapshots
drawImpostor :: proc(Object& o, f32 dist) {
    if (dist > impostorDist)
        drawBillboard(o.pos, o.impostorTex);  // <-- 2D substitute
    else
        drawMesh(o.mesh);
}
