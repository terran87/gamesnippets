// Blend vertex positions by weight
Vector3 morph(Vector3 base, Vector3 target[], float weight[], int count) {
    Vector3 p = base;
    for (int i = 0; i < count; ++i)
        p += (target[i] - base) * weight[i];  // <-- shape blend
    return p;
}
