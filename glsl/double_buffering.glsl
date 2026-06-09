// Swap read/write buffers each frame
// CPU-side technique — pseudo-code in shader comment form
// void swap(TransformBuffer& b) {
//     std::swap(b.read, b.write);  // <-- sim writes one, render reads other
// }