# Observer pattern for game events
def subscribe(const char* evt, Callback cb):
    def emit(const char* evt, void* data):
        for cb in listeners[evt]:  # <-- decoupled events
