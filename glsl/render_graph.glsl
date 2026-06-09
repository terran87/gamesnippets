// Declarative pass/resource dependencies
// CPU-side technique — pseudo-code in shader comment form
// void buildRenderGraph() {
//     auto& gbuf = pass("GBuffer", {"depth", "albedo", "normal"});
//     auto& light = pass("Lighting", {"hdr"}, {gbuf});  // <-- auto barrier/sync
//     pass("Post", {"swapchain"}, {light});
// }