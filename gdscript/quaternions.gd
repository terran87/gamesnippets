# Rotation without gimbal lock
class Quat { float x, y, z, w; }:
	Quat rotate(Quat q, vec3 axis, float angle)
	Quat dq = axisAngle(axis, angle)
	return normalize(mul(q, dq))  # <-- Hamilton product
