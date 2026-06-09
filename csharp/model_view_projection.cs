// Object . world . view . clip
Matrix4x4 mvp(Matrix4x4 model, Matrix4x4 view, Matrix4x4 proj) {
    return proj * view * model;  // <-- standard transform chain
}
Vector4 clip = mvp * Vector4(localPos, 1);
