// Global typed message queue
struct Msg { enum Type { Damage, Pickup } type; &mut fn payload; };
VecDeque<Msg> bus;
fn dispatch() {
    while (!bus.empty()) { auto m = bus.front(); bus.pop(); handlers[m.type](m); }  // <-- bus
}
