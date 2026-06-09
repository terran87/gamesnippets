# Watch file changes, reload resource
def poll_hot_reload():
    for asset in watched:
        if fileModified(asset.path):
            asset.reloadFromDisk()  # <-- live shader/texture update
