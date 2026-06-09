// Watch file changes, reload resource
// CPU-side technique — pseudo-code in shader comment form
// void pollHotReload() {
//     for (auto& asset : watched) {
//         if (fileModified(asset.path))
//             asset.reloadFromDisk();
// }  // <-- live shader/texture update
// }