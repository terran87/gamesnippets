# Screen click -> world ray -> object hit
def pick(int mx, int my):  # -> Object*
    Ray r = screenToWorldRay(mx, my, invViewProj)
    float best = FLT_MAX; Object* hit = nullptr
    for o in objects:
        if float t; intersect(r, o, t)  and  t < best:  # <-- pick
                best = t; hit = &o
            return hit
