// Sound attached to world position
void Cplay3D::Execute(Sound& s, vec3 pos) {
    vec3 rel = pos - listener.pos;
    channel.setPan(azimuth(rel));
    channel.setVolume(distanceAtten(length(rel)));  // <-- spatial audio
}
