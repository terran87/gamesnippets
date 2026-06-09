// Dynamic modules register hooks
fn loadPlugin(const &mut char path) {
    &mut auto lib = dlopen(path);
    auto reg = (RegisterFn)dlsym(lib, "registerPlugin");
    reg(pluginHost);  // <-- extend engine at runtime
}
