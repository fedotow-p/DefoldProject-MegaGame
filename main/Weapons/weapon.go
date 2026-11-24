components {
  id: "weapon"
  component: "/main/Weapons/weapon.script"
}
embedded_components {
  id: "sprite"
  type: "sprite"
  data: "default_animation: \"bullet\"\n"
  "material: \"/builtins/materials/sprite.material\"\n"
  "textures {\n"
  "  sampler: \"texture_sampler\"\n"
  "  texture: \"/assets/weapon/bullets.atlas\"\n"
  "}\n"
  ""
}
