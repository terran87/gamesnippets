// Linear lighting . sRGB output
Vec3 toSRGB(Vec3 linear) {
    return pow(linear, Vec3(1.0/2.2));  // <-- correct display gamma
}
