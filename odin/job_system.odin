// Worker threads process job queue
jobSystemWorker :: proc() {
    while (running) {
        Job j = queue.pop();
        j.function(j.data);  // <-- parallel work stealing
    }
}
