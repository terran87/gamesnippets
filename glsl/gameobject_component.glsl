// Unity-style composition
// CPU-side technique — pseudo-code in shader comment form
// class GameObject {
//     std::vector<Component*> components;
// public:
//     template<typename T> T* add() { auto* c = new T(); components.push_back(c); return c; }
//     void update(float dt) { for (auto* c : components) c->update(dt); }  // <-- components
// };