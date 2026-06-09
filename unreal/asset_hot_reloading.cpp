// Watch file changes, reload resource
void UpollHotReload::Run() {
    for (auto& asset : watched) {
        if (fileModified(asset.path))
            asset.reloadFromDisk();
}  // <-- live shader/texture update
}
