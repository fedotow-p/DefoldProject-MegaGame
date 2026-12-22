embedded_components {
  id: "sprite"
  type: "sprite"
  data: "default_animation: \"Crown\"\n"
  "material: \"/builtins/materials/sprite.material\"\n"
  "size_mode: SIZE_MODE_MANUAL\n"
  "size { x: 48 y: 48 }\n"
  "textures { sampler: \"texture_sampler\" texture: \"/assets/Art/Objects/Objects.atlas\" }\n"
}
embedded_components {
  id: "pickup"
  type: "collisionobject"
  data: "type: COLLISION_OBJECT_TYPE_TRIGGER\n"
  "mass: 0.0\n"
  "friction: 0.0\n"
  "restitution: 0.0\n"
  "group: \"crown\"\n"
  "mask: \"player\"\n"
  "embedded_collision_shape {\n"
  "  shapes { shape_type: TYPE_BOX position {} rotation {} index: 0 count: 3 }\n"
  "  data: 18 data: 15 data: 1\n"
  "}\n"
}
