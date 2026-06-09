// Unity-style composition
class GameObject {
    List<Component*> components;
public:
    T add() { auto c = new T(); components.push_back(c); return c; }
    void update(float dt) { foreach (var c in components) c.update(dt); }  // <-- components
};
