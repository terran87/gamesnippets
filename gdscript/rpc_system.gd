# Remote procedure calls over network
func rpc_shoot(uint32_t playerId, vec3 dir) -> void:
	if (isServer) serverHandleShoot(playerId, dir)
	else sendPacket(RPC_Shoot, playerId, dir)  # <-- remote invoke
