// Linear lighting . sRGB output
Vector3 toSRGB(Vector3 linear) {
    return pow(linear, Vector3(1.0/2.2));  // <-- correct display gamma
}
