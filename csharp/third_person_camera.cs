// Camera behind and above target
void updateThirdPerson(ref Camera c, ref Entity target) {
    Vector3 offset = target.rot * Vector3(0, 2, -5);
    c.pos = target.pos + offset;
    c.view = lookAt(c.pos, target.pos + Vector3(0,1,0), up);  // <-- orbit offset
}
