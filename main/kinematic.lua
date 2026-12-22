local M = {}

function M.resolve_contact(self, contact)
	local normal = contact.normal
	local remaining = contact.distance - vmath.dot(self.correction, normal)
	if contact.distance > 0 and remaining > 0 then
		local compensation = normal * remaining
		go.set_position(go.get_position() + compensation)
		self.correction = self.correction + compensation
	end
end

return M
