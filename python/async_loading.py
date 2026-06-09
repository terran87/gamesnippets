# Background thread loads assets
def request_load(AssetHandle h):
    jobQueue.push([h]
    auto data = readFile(h.path)
    readyQueue.push(  # <-- non-blocking IO
        h, decode(data)})
    })
