// Threshold bright pixels, blur, add back
Vec3 bloom(Vec3 color) {
    f32 bright = max(dot(color, Vec3(0.2126,0.7152,0.0722)) - threshold, 0.0);
    Vec3 glow = blur(bright * color);  // <-- extract + blur highlights
    return color + glow;
}
