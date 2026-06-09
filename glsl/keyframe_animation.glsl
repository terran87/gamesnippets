// Interpolate stored key poses over time
// CPU-side technique — pseudo-code in shader comment form
// Vec3 evalKeyframe(Keyframe<Vec3>* keys, int n, float t) {
//     int i = findInterval(keys, n, t);
//     float u = (t - keys[i].time) / (keys[i+1].time - keys[i].time);
//     return lerp(keys[i].value, keys[i+1].value, u);  // <-- keyframe lerp
// }