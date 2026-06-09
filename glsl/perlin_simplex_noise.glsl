// Smooth gradient noise
// CPU-side technique — pseudo-code in shader comment form
// float perlin2D(float x, float y) {
//     int xi = floor(x), yi = floor(y);
//     float xf = x - xi, yf = y - yi;
//     float u = fade(xf), v = fade(yf);
//     return lerp(lerp(grad(xi,yi,xf,yf), grad(xi+1,yi,xf-1,yf), u),
//                 lerp(grad(xi,yi+1,xf,yf-1), grad(xi+1,yi+1,xf-1,yf-1), u), v);  // <-- Perlin
// }