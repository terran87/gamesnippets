// Unity-style composition
class GameObject {
    std::vector<Component*> components;
public:
    template<typename T> T* add() { auto* c = new T(); components.push_back(c); return c; }
    void Cupdate::Execute(float dt) { for (auto* c : components) c->update(dt); }  // <-- components
};
