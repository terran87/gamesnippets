// Screen-space ortho UI layer (Unreal UMG/Slate)
void UGameHUD::DrawUI(AHUD* HUD) {
    for (UUserWidget* W : Widgets)
        W->AddToViewport();  // <-- HUD on top
}
