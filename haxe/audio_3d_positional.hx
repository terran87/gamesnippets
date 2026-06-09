// Sound attached to world position
function play3D(Sound& s, vec3 pos) {
    vec3 rel = pos - listener.pos;
    channel.setPan(azimuth(rel));
    channel.setVolume(distanceAtten(length(rel)));  // <-- spatial audio
}
