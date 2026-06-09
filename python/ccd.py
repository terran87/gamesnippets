# Swept test prevents tunneling at high speed
def swept_aabb(AABB moving, vec3 vel, float dt, AABB staticBox):  # -> bool
    AABB expanded = staticBox.merged(moving.translated(vel * dt))
    def aabb_overlap(moving, expanded):  # -> return  # <-- continuous broadphase
