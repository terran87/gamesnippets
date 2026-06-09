// Dynamic modules register hooks
// CPU-side — pseudo Metal comment form
// void loadPlugin(const char* path) {
// auto* lib = dlopen(path);
// auto reg = (RegisterFn)dlsym(lib, "registerPlugin");
// reg(pluginHost);  // <-- extend engine at runtime
// }
