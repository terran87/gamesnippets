-- Observer pattern for game events
function subscribe(const char* evt, Callback cb)  listeners[evt].push_back(cb); 
function emit(const char* evt, void* data) 
    for _, cb in ipairs(listeners[evt]) 
    cb(data);
  -- <-- decoupled events
