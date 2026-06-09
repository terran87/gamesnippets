// Object . world . view . clip
Mat4 mvp(Mat4 model, Mat4 view, Mat4 proj) {
    return proj * view * model;  // <-- standard transform chain
}
Vec4 clip = mvp * Vec4(localPos, 1);
