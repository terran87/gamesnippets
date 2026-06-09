# Rotation without gimbal lock
class Quat:
    def rotate(Quat q, vec3 axis, float angle):  # -> Quat
        Quat dq = axisAngle(axis, angle)
        def normalize(mul(q, dq)):  # -> return  # <-- Hamilton product
