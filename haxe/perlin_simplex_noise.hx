// Smooth gradient noise
Float perlin2D(Float x, Float y) {
    Int xi = floor(x), yi = floor(y);
    Float xf = x - xi, yf = y - yi;
    Float u = fade(xf), v = fade(yf);
    return lerp(lerp(grad(xi,yi,xf,yf), grad(xi+1,yi,xf-1,yf), u),
                lerp(grad(xi,yi+1,xf,yf-1), grad(xi+1,yi+1,xf-1,yf-1), u), v);  // <-- Perlin
}
