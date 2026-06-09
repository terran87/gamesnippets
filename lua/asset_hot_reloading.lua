-- Watch file changes, reload resource
function pollHotReload() 
    for _, asset in ipairs(watched) 
        if (fileModified(asset.path))
            asset.reloadFromDisk();
  -- <-- live shader/texture update
