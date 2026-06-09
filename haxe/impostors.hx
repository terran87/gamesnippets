// Distant objects use billboard snapshots
function drawImpostor(Object& o, Float dist) {
    if (dist > impostorDist)
        drawBillboard(o.pos, o.impostorTex);  // <-- 2D substitute
    else
        drawMesh(o.mesh);
}
