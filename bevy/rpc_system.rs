// Remote procedure calls over network
fn rpcShoot(u32 playerId, vec3 dir) {
    if (isServer) serverHandleShoot(playerId, dir);
    else sendPacket(RPC_Shoot, playerId, dir);  // <-- remote invoke
}
