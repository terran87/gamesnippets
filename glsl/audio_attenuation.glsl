// Volume falls off with distance
// CPU-side technique — pseudo-code in shader comment form
// float attenuate(float dist, float refDist, float maxDist) {
//     if (dist >= maxDist) return 0;
//     return refDist / (refDist + rolloff * (dist - refDist));  // <-- inverse model
// }