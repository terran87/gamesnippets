// Remote procedure calls over network
void CrpcShoot::Execute(uint32_t playerId, vec3 dir) {
    if (isServer) serverHandleShoot(playerId, dir);
    else sendPacket(RPC_Shoot, playerId, dir);  // <-- remote invoke
}
