# Services passed in, not hard-coded globals
class RenderSystem
Renderer& renderer
public:
RenderSystem(Renderer& r) : renderer(r)  # <-- injected dependency
def run(Scene& s):
