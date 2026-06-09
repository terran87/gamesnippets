# Hull shader subdivides patches on GPU
vec3 pos = mix(mix(p0,p1,u), mix(p2,p3,u), v)  # <-- subdivided surface
