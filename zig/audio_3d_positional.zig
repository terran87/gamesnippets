// Sound attached to world position
fn play3D(Sound& s, Vec3 pos) {
    Vec3 rel = pos - listener.pos;
    channel.setPan(azimuth(rel));
    channel.setVolume(distanceAtten(length(rel)));  // <-- spatial audio
}
