// Distant objects use billboard snapshots
void drawImpostor(Object& o, float dist) {
    if (dist > impostorDist)
        drawBillboard(o.pos, o.impostorTex);  // <-- 2D substitute
    else
        drawMesh(o.mesh);
}
