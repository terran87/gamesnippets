// Worker threads process job queue
// CPU-side technique — pseudo-code in shader comment form
// void jobSystemWorker() {
//     while (running) {
//         Job j = queue.pop();
//         j.function(j.data);  // <-- parallel work stealing
//     }
// }