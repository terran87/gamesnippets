# Pitch/yaw/roll (simple but gimbal-prone)
def from_euler(float pitch, float yaw, float roll):  # -> mat4
    def rot_y(yaw) * rotX(pitch) * rotZ(roll):  # -> return  # <-- Euler order matters
