// Watch file changes, reload resource
fn pollHotReload() {
    for (watched) |*const| asset {
        if (fileModified(asset.path))
            asset.reloadFromDisk();
}  // <-- live shader/texture update
}
