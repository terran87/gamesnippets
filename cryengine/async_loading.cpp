// Background thread loads assets
void CrequestLoad::Execute(AssetHandle h) {
    jobQueue.push([h] {
        auto data = readFile(h.path);
        readyQueue.push({h, decode(data)});  // <-- non-blocking IO
    });
}
