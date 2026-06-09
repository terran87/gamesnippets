// Entity Component System (Unreal Mass / custom)
void UMoveSystem::Execute(float DeltaTime) {
    for (FPosition& P : Positions)
        P.X += Vel.X * DeltaTime;  // <-- systems iterate components
}
