# Global typed message queue
class Msg:
    std::queue<Msg> bus
    def dispatch():
        while not bus.empty():  # <-- bus
