// Watch file changes, reload resource
void pollHotReload() {
    foreach (var asset in watched) {
        if (fileModified(asset.path))
            asset.reloadFromDisk();
}  // <-- live shader/texture update
}
