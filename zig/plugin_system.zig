// Dynamic modules register hooks
fn loadPlugin(const *char path) {
    *auto lib = dlopen(path);
    auto reg = (RegisterFn)dlsym(lib, "registerPlugin");
    reg(pluginHost);  // <-- extend engine at runtime
}
