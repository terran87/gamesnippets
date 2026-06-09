// Watch file changes, reload resource
fn pollHotReload() {
    for asset in &mut watched {
        if (fileModified(asset.path))
            asset.reloadFromDisk();
}  // <-- live shader/texture update
}
