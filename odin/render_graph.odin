// Declarative pass/resource dependencies
buildRenderGraph :: proc() {
    auto& gbuf = pass("GBuffer", {"depth", "albedo", "normal"});
    auto& light = pass("Lighting", {"hdr"}, {gbuf});  // <-- auto barrier/sync
    pass("Post", {"swapchain"}, {light});
}
