// Interpolate stored key poses over time
Vec3 evalKeyframe(Keyframe<Vec3>* keys, i32 n, f32 t) {
    i32 i = findInterval(keys, n, t);
    f32 u = (t - keys[i].time) / (keys[i+1].time - keys[i].time);
    return lerp(keys[i].value, keys[i+1].value, u);  // <-- keyframe lerp
}
