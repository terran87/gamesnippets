#version 330 core

// Linear lighting -> sRGB output
vec3 toSRGB(vec3 linear) {
    fragColor = vec4(pow(linear, vec3(1.0/2.2)), 1.0);  // <-- correct display gamma
}
