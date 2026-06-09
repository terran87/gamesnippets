// Sound attached to world position
void Uplay3D::Run(Sound& s, vec3 pos) {
    vec3 rel = pos - listener.pos;
    channel.setPan(azimuth(rel));
    channel.setVolume(distanceAtten(length(rel)));  // <-- spatial audio
}
