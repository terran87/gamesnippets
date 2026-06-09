// Measure GPU pass duration
// CPU-side — pseudo Metal comment form
// void timePass(const char* name, std::function<void()> pass) {
// GLuint q; glGenQueries(1, &q);
// glBeginQuery(GL_TIME_ELAPSED, q);
// pass();
// glEndQuery(GL_TIME_ELAPSED);  // <-- GPU timestamp
// }
