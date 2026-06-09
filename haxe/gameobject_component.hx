// Unity-style composition
class GameObject {
    Array<Component*> components;
public:
    template<typename T> T* add() { auto* c = new T(); components.push_back(c); return c; }
    function update(Float dt) { for (auto* c : components) c.update(dt); }  // <-- components
};
