// Unity-style composition
class GameObject {
    ArrayList(Component*) components;
public:
    *T add() { *auto c = new T(); components.push_back(c); return c; }
    fn update(f32 dt) { for (components) |*| c c.update(dt); }  // <-- components
};
