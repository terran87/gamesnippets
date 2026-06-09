// Volume falls off with distance
float attenuate(float dist, float refDist, float maxDist) {
    if (dist >= maxDist) return 0;
    return refDist / (refDist + rolloff * (dist - refDist));  // <-- inverse model
}
