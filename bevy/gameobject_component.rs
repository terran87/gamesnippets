// Unity-style composition
class GameObject {
    Vec<Component*> components;
public:
    template<typename T> T* add() { auto* c = new T(); components.push_back(c); return c; }
    fn update(f32 dt) { for (auto* c : components) c.update(dt); }  // <-- components
};
