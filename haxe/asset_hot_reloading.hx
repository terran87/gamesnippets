// Watch file changes, reload resource
function pollHotReload() {
    for (asset in watched) {
        if (fileModified(asset.path))
            asset.reloadFromDisk();
}  // <-- live shader/texture update
}
