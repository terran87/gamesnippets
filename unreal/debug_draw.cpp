// Immediate lines/boxes for visualization
void UdebugDrawAABB::Run(AABB b, Color c) {
    drawLine(b.min, {b.max.x,b.min.y,b.min.z}, c);
    // ... 12 edges  <-- overlay geometry
}
