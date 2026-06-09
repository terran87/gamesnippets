-- Shared key-value store for AI agents
template<typename T>
function set(Blackboard& bb, const char* key, T val)  bb.data[key] = val; 
bool seePlayer(Agent& a) 
    return bb.get<bool>("playerVisible");  -- <-- shared AI memory
