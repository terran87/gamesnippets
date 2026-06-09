-- G-buffer pass then lighting pass
function deferredRender(Scene& s) 
    bindGBuffer();  -- albedo, normal, depth
    for _, o in ipairs(s.objects) 
    drawMesh(o);
  -- <-- geometry to G-buffer
    bindLightingTarget();
    for _, L in ipairs(s.lights) 
        drawFullscreenQuad(L);
  -- <-- light accumulation from G-buffer
