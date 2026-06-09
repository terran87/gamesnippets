// Shared key-value store for AI agents

fn set(&mut Blackboard bb, const &mut char key, T val) { bb.data[key] = val; }
bool seePlayer(&mut Agent a) {
    return bb.get<bool>("playerVisible");  // <-- shared AI memory
}
