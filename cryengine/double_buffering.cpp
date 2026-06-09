// Swap read/write buffers each frame
void Cswap::Execute(TransformBuffer& b) {
    std::swap(b.read, b.write);  // <-- sim writes one, render reads other
}
