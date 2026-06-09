// Swap read/write buffers each frame
// CPU-side — pseudo Metal comment form
// void swap(TransformBuffer& b) {
// std::swap(b.read, b.write);  // <-- sim writes one, render reads other
// }
