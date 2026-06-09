# Pick mesh detail by distance to camera
def select_lod(Object& o, float dist):  # -> Mesh*
    if dist < 20:
        return o.lod0
    if dist < 80:
        return o.lod1
    return o.lod2  # <-- fewer triangles far away
