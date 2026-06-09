// Camera behind and above target
fn updateThirdPerson(&mut Camera c, &mut Entity target) {
    Vec3 offset = target.rot * Vec3(0, 2, -5);
    c.pos = target.pos + offset;
    c.view = lookAt(c.pos, target.pos + Vec3(0,1,0), up);  // <-- orbit offset
}
