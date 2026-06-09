-- Lights evaluated each frame in real time
function updateLights(Scene& s, float dt) 
    for _, L in ipairs(s.lights) 
        L.intensity = computeAtRuntime(L, s);
  -- <-- no prebake
    shadeAll(s);
