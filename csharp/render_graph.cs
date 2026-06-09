// Declarative pass/resource dependencies
void buildRenderGraph() {
    ref auto gbuf = pass("GBuffer", {"depth", "albedo", "normal"});
    ref auto light = pass("Lighting", {"hdr"}, {gbuf});  // <-- auto barrier/sync
    pass("Post", {"swapchain"}, {light});
}
