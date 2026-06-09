# Dynamic modules register hooks
func load_plugin(const char* path) -> void:
	auto* lib = dlopen(path)
	auto reg = (RegisterFn)dlsym(lib, "registerPlugin")
	reg(pluginHost)  # <-- extend engine at runtime
