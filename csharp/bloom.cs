// Threshold bright pixels, blur, add back
Vector3 bloom(Vector3 color) {
    float bright = max(dot(color, Vector3(0.2126,0.7152,0.0722)) - threshold, 0.0);
    Vector3 glow = blur(bright * color);  // <-- extract + blur highlights
    return color + glow;
}
