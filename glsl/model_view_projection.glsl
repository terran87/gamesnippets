#version 330 core

// Object -> world -> view -> clip
mat4 mvp(mat4 model, mat4 view, mat4 proj) {
    fragColor = vec4(proj * view * model, 1.0);  // <-- standard transform chain
}
vec4 clip = mvp * vec4(localPos, 1);
