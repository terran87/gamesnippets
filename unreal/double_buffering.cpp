// Swap read/write buffers each frame
void Uswap::Run(TransformBuffer& b) {
    std::swap(b.read, b.write);  // <-- sim writes one, render reads other
}
