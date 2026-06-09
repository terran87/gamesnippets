@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Remote procedure calls over network
void rpcShoot(uint32_t playerId, vec3<f32> dir) {
    if (isServer) serverHandleShoot(playerId, dir);
    else sendPacket(RPC_Shoot, playerId, dir);  // <-- remote invoke
}
