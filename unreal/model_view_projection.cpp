// Object -> world -> view -> clip
mat4 mvp(mat4 model, mat4 view, mat4 proj) {
    return proj * view * model;  // <-- standard transform chain
}
vec4 clip = mvp * vec4(localPos, 1);
