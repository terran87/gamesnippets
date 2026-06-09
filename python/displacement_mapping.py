# Tessellation displaces actual vertices
float disp = texture(heightMap, tessCoord).r
pos += normal * disp * scale  # <-- real geometry offset on GPU
