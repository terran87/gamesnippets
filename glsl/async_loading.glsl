// Background thread loads assets
// CPU-side technique — pseudo-code in shader comment form
// void requestLoad(AssetHandle h) {
//     jobQueue.push([h] {
//         auto data = readFile(h.path);
//         readyQueue.push({h, decode(data)});  // <-- non-blocking IO
//     });
// }