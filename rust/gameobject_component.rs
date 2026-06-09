// Unity-style composition
class GameObject {
    Vec<Component*> components;
public:
     &mut T add() { &mut auto c = new T(); components.push_back(c); return c; }
    fn update(f32 dt) { for c in &components c.update(dt); }  // <-- components
};
