# Declarative pass/resource dependencies
def build_render_graph():
    auto& gbuf = pass("GBuffer",
        "depth", "albedo", "normal"})
    auto& light = pass("Lighting",  # <-- auto barrier/sync
        "hdr"}, {gbuf})
    pass("Post",
        "swapchain"}, {light})
