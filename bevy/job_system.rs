// Worker threads process job queue
fn jobSystemWorker() {
    while (running) {
        Job j = queue.pop();
        j.function(j.data);  // <-- parallel work stealing
    }
}
