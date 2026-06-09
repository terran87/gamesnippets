// Watch file changes, reload resource
pollHotReload :: proc() {
    for &asset in watched {
        if (fileModified(asset.path))
            asset.reloadFromDisk();
}  // <-- live shader/texture update
}
