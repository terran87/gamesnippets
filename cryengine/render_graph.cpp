// Declarative pass/resource dependencies
void CbuildRenderGraph::Execute() {
    auto& gbuf = pass("GBuffer", {"depth", "albedo", "normal"});
    auto& light = pass("Lighting", {"hdr"}, {gbuf});  // <-- auto barrier/sync
    pass("Post", {"swapchain"}, {light});
}
