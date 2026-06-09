// Unity-style composition
class GameObject {
    [dynamic]Component* components;
public:
    template<typename T> T* add() { auto* c = new T(); components.push_back(c); return c; }
    update :: proc(f32 dt) { for (auto* c : components) c.update(dt); }  // <-- components
};
