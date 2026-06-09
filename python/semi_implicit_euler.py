# Velocity then position (common in games)
def semi_implicit_euler(Body& b, float dt):
    b.vel += b.accel * dt
    b.pos += b.vel * dt  # <-- symplectic Euler
