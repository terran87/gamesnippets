// Swap read/write buffers each frame
function swap(TransformBuffer& b) {
    std::swap(b.read, b.write);  // <-- sim writes one, render reads other
}
