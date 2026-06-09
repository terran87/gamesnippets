# Merge draws sharing same material/texture
class DrawCmd:
    def flush_batch(Batch& b):
        bindTexture(b.texture)
        drawIndexedInstanced(b.indices, b.cmds, b.cmdCount)  # <-- one draw, many quads
