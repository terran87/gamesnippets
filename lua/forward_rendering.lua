-- Each object: bind material, apply all lights in one pass
function forwardPass(const Scene& scene) 
    for _, obj in ipairs(scene.objects) 
        bindMaterial(obj.material);
        for _, light in ipairs(scene.lights) 
            setLight(light);
  -- <-- per-object lighting in forward pass
        drawMesh(obj.mesh);
    
