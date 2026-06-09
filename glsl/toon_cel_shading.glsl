// Quantize lighting into discrete bands
// CPU-side technique — pseudo-code in shader comment form
// float toonShade(float ndotl) {
//     if (ndotl > 0.75f) return 1.0f;
//     if (ndotl > 0.5f)  return 0.6f;  // <-- stepped shading bands
//     if (ndotl > 0.25f) return 0.3f;
//     return 0.1f;
// }