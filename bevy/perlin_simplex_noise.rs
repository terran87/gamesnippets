// Smooth gradient noise
f32 perlin2D(f32 x, f32 y) {
    int xi = floor(x), yi = floor(y);
    f32 xf = x - xi, yf = y - yi;
    f32 u = fade(xf), v = fade(yf);
    return lerp(lerp(grad(xi,yi,xf,yf), grad(xi+1,yi,xf-1,yf), u),
                lerp(grad(xi,yi+1,xf,yf-1), grad(xi+1,yi+1,xf-1,yf-1), u), v);  // <-- Perlin
}
