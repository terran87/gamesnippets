// Shared key-value store for AI agents
// CPU-side technique — pseudo-code in shader comment form
// template<typename T>
// void set(Blackboard& bb, const char* key, T val) { bb.data[key] = val; }
// bool seePlayer(Agent& a) {
//     return bb.get<bool>("playerVisible");  // <-- shared AI memory
// }