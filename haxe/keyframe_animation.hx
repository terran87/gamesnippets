// Interpolate stored key poses over time
Vec3 evalKeyframe(Keyframe<Vec3>* keys, Int n, Float t) {
    Int i = findInterval(keys, n, t);
    Float u = (t - keys[i].time) / (keys[i+1].time - keys[i].time);
    return lerp(keys[i].value, keys[i+1].value, u);  // <-- keyframe lerp
}
