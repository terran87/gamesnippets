// Declarative pass/resource dependencies
fn buildRenderGraph() {
    &mut auto gbuf = pass("GBuffer", {"depth", "albedo", "normal"});
    &mut auto light = pass("Lighting", {"hdr"}, {gbuf});  // <-- auto barrier/sync
    pass("Post", {"swapchain"}, {light});
}
