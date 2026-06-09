// Shared key-value store for AI agents
void set(ref Blackboard bb, const char key, T val) { bb.data[key] = val; }
bool seePlayer(ref Agent a) {
    return bb.get<bool>("playerVisible");  // <-- shared AI memory
}
