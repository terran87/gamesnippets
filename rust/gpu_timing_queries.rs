// Measure GPU pass duration
fn timePass(const &mut char name, std::function<fn()> pass) {
    GLuint q; glGenQueries(1, &q);
    glBeginQuery(GL_TIME_ELAPSED, q);
    pass();
    glEndQuery(GL_TIME_ELAPSED);  // <-- GPU timestamp
}
