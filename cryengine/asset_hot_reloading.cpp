// Watch file changes, reload resource
void CpollHotReload::Execute() {
    for (auto& asset : watched) {
        if (fileModified(asset.path))
            asset.reloadFromDisk();
}  // <-- live shader/texture update
}
