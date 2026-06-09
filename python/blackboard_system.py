# Shared key-value store for AI agents
# template<typename T>
def set(Blackboard& bb, const char* key, T val):
    def see_player(Agent& a):  # -> bool
        return bb.get<bool>("playerVisible")  # <-- shared AI memory
