# Unity-style composition
class GameObject
std::vector<Component*> components
public:
template<typename T> T* add() { auto* c = new T(); components.push_back(c); return c; }
func update(float dt) { for (auto* c : components) c->update(dt); }) -> void:  # <-- components
