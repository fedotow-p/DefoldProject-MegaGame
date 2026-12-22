components {
  id: "door"
  component: "/main/Objects/Door/Door.script"
  properties {
    id: "double"
    value: "true"
    type: PROPERTY_TYPE_BOOLEAN
  }
}
embedded_components {
  id: "range"
  type: "collisionobject"
  data: "type: COLLISION_OBJECT_TYPE_TRIGGER\n"
  "mass: 0.0\n"
  "friction: 0.0\n"
  "restitution: 0.0\n"
  "group: \"door_zone\"\n"
  "mask: \"player\"\n"
  "embedded_collision_shape {\n"
  "  shapes {\n"
  "    shape_type: TYPE_BOX\n"
  "    position {\n"
  "    }\n"
  "    rotation {\n"
  "    }\n"
  "    index: 0\n"
  "    count: 3\n"
  "  }\n"
  "  data: 64.0\n"
  "  data: 48.0\n"
  "  data: 1.0\n"
  "}\n"
  ""
}
embedded_components {
  id: "Left"
  type: "factory"
  data: "prototype: \"/main/Objects/Door/LeftLeaf.go\"\n"
  ""
}
embedded_components {
  id: "Right"
  type: "factory"
  data: "prototype: \"/main/Objects/Door/RightLeaf.go\"\n"
  ""
}
