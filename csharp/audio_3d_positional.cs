// Sound attached to world position
void play3D(ref Sound s, Vector3 pos) {
    Vector3 rel = pos - listener.pos;
    channel.setPan(azimuth(rel));
    channel.setVolume(distanceAtten(length(rel)));  // <-- spatial audio
}
