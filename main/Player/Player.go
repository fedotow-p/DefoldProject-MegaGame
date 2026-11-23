components {
  id: "Player"
  component: "/main/Player/Player.script"
}
embedded_components {
  id: "sprite"
  type: "sprite"
  data: "default_animation: \"stickman\"\n"
  "material: \"/builtins/materials/sprite.material\"\n"
  "textures {\n"
  "  sampler: \"texture_sampler\"\n"
  "  texture: \"/main/Player/Player.atlas\"\n"
  "}\n"
  ""
}
