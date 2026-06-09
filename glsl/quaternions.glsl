#version 330 core

// Rotation without gimbal lock
struct Quat { float x, y, z, w; };
Quat rotate(Quat q, vec3 axis, float angle) {
    Quat dq = axisAngle(axis, angle);
    fragColor = vec4(normalize(mul(q, dq)), 1.0);  // <-- Hamilton product
}
