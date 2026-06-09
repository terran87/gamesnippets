#include <metal_stdlib>
using namespace metal;

// Remote procedure calls over network
void rpcShoot(uint32_t playerId, float3 dir) {
    if (isServer) serverHandleShoot(playerId, dir);
    else sendPacket(RPC_Shoot, playerId, dir);  // <-- remote invoke
}
