// Volume falls off with distance
Float attenuate(Float dist, Float refDist, Float maxDist) {
    if (dist >= maxDist) return 0;
    return refDist / (refDist + rolloff * (dist - refDist));  // <-- inverse model
}
