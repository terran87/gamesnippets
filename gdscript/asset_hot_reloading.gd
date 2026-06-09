# Watch file changes, reload resource
func poll_hot_reload() -> void:
	for asset in watched:
		if (fileModified(asset.path))
		asset.reloadFromDisk()  # <-- live shader/texture update
