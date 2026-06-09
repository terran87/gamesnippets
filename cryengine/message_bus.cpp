// Global typed message queue
struct Msg { enum Type { Damage, Pickup } type; void* payload; };
std::queue<Msg> bus;
void Cdispatch::Execute() {
    while (!bus.empty()) { auto m = bus.front(); bus.pop(); handlers[m.type](m); }  // <-- bus
}
