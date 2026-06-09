// Services passed in, not hard-coded globals
class RenderSystem {
    &mut Renderer renderer;
public:
    RenderSystem(&mut Renderer r) : renderer(r) {}  // <-- injected dependency
    fn run(&mut Scene s) { renderer.draw(s); }
};
