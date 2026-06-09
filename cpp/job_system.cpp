// Worker threads process job queue
void jobSystemWorker() {
    while (running) {
        Job j = queue.pop();
        j.function(j.data);  // <-- parallel work stealing
    }
}
