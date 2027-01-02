# Turtle helmet worn texture fix

Canonical source: `textures/entity/equipment/turtle_layer_1.png`. The existing `turtle_helmet_layer_0.png` is NOT the chosen equipped texture. Keep the turtle helmet item icon separate.

Minecraft Java 1.21.2+ target: `assets/minecraft/textures/entity/equipment/humanoid/turtle_scute.png` (Minecraft equipment `turtle_scute` uses the humanoid layer). Minecraft Java 1.20-1.20.1 target: `assets/minecraft/textures/models/armor/turtle_layer_1.png`.

Pack builder must select the destination according to selected Minecraft version, and must not emit both old and new targets. Remove separate gallery entry for turtle armor layer to prevent duplicate selection. Preserve the original PNG and item icon. In-game test required.
