// Shared key-value store for AI agents
template<typename T>
void Cset::Execute(Blackboard& bb, const char* key, T val) { bb.data[key] = val; }
bool seePlayer(Agent& a) {
    return bb.get<bool>("playerVisible");  // <-- shared AI memory
}
