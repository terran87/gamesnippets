// Remote procedure calls over network
void rpcShoot(uint playerId, Vector3 dir) {
    if (isServer) serverHandleShoot(playerId, dir);
    else sendPacket(RPC_Shoot, playerId, dir);  // <-- remote invoke
}
