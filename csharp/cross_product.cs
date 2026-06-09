// Perpendicular vector / surface normal
Vector3 cross(Vector3 a, Vector3 b) {
    return { a.y*b.z - a.z*b.y, a.z*b.x - a.x*b.z, a.x*b.y - a.y*b.x };  // <-- normal from edges
}
