# Declarative pass/resource dependencies
func build_render_graph() -> void:
	auto& gbuf = pass("GBuffer", {"depth", "albedo", "normal"})
	auto& light = pass("Lighting", {"hdr"}, {gbuf})  # <-- auto barrier/sync
	pass("Post", {"swapchain"}, {light})
