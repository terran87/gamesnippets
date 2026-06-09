// Dynamic modules register hooks
void UloadPlugin::Run(const char* path) {
    auto* lib = dlopen(path);
    auto reg = (RegisterFn)dlsym(lib, "registerPlugin");
    reg(pluginHost);  // <-- extend engine at runtime
}
