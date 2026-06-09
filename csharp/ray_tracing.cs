// Trace primary ray, intersect scene BVH
Hit trace(Ray r, ref BVH bvh) {
    Hit best = miss();
    bvh.traverse(r, [&](const ref Triangle tri) {
        if (float t; intersect(r, tri, t) && t < best.t)
            best = {t, tri, tri.normal};  // <-- RT intersection
    });
    return best;
}
