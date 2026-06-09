// Remote procedure calls over network
rpcShoot :: proc(u32 playerId, vec3 dir) {
    if (isServer) serverHandleShoot(playerId, dir);
    else sendPacket(RPC_Shoot, playerId, dir);  // <-- remote invoke
}
