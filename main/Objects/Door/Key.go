embedded_components {
  id: "Key"
  type: "sprite"
  data: "default_animation: \"Key\"\nmaterial: \"/builtins/materials/sprite.material\"\nsize_mode: SIZE_MODE_MANUAL\nsize { x: 48 y: 48 }\ntextures { sampler: \"texture_sampler\" texture: \"/assets/Art/Objects/Objects.atlas\" }\n"
  position { x: 0 y: 0 }
}
embedded_components {
  id: "pickup"
  type: "collisionobject"
  data: "type: COLLISION_OBJECT_TYPE_TRIGGER\nmass: 0.0\nfriction: 0.0\nrestitution: 0.0\ngroup: \"key\"\nmask: \"player\"\nembedded_collision_shape {\n  shapes { shape_type: TYPE_BOX position {} rotation {} index: 0 count: 3 }\n  data: 20\n  data: 20\n  data: 1.0\n}\n"
  position { x: 0 y: 0 }
}
