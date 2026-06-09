# Background thread loads assets
func request_load(AssetHandle h) -> void:
	jobQueue.push([h]
	auto data = readFile(h.path)
	readyQueue.push({h, decode(data)})  # <-- non-blocking IO
	})
