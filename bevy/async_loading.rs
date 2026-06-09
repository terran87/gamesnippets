// Background thread loads assets
fn requestLoad(AssetHandle h) {
    jobQueue.push([h] {
        auto data = readFile(h.path);
        readyQueue.push({h, decode(data)});  // <-- non-blocking IO
    });
}
