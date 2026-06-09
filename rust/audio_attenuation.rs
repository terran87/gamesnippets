// Volume falls off with distance
f32 attenuate(f32 dist, f32 refDist, f32 maxDist) {
    if (dist >= maxDist) return 0;
    return refDist / (refDist + rolloff * (dist - refDist));  // <-- inverse model
}
