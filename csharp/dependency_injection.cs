// Services passed in, not hard-coded globals
class RenderSystem {
    ref Renderer renderer;
public:
    RenderSystem(ref Renderer r) : renderer(r) {}  // <-- injected dependency
    void run(ref Scene s) { renderer.draw(s); }
};
