// Worker threads process job queue
function jobSystemWorker() {
    while (running) {
        Job j = queue.pop();
        j.function(j.data);  // <-- parallel work stealing
    }
}
