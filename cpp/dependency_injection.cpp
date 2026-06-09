// Services passed in, not hard-coded globals
class RenderSystem {
    Renderer& renderer;
public:
    RenderSystem(Renderer& r) : renderer(r) {}  // <-- injected dependency
    void run(Scene& s) { renderer.draw(s); }
};
