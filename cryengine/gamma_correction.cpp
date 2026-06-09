// Linear lighting -> sRGB output
vec3 toSRGB(vec3 linear) {
    return pow(linear, vec3(1.0/2.2));  // <-- correct display gamma
}
