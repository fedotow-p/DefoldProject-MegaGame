local M = {}
local slots = {}
local ids = { "/Blue", "/Orange" }
local walls = { hash("obstacle") }
local map = "/Background#Level1"
local TILE = 64
local half, depth
local dot = vmath.dot
local function tangent(n)
	return vmath.vector3(-n.y, n.x, 0)
end

function M.reset()
	slots = {}
	local size = go.get("/Blue#sprite", "size")
	half, depth = size.y * 0.5, size.x * 0.5
	sprite.play_flipbook("/Orange#sprite", "OrangePortla")
	for _, id in ipairs(ids) do msg.post(id .. "#sprite", "disable") end
end

function M.cast(a, b)
	return physics.raycast(a, b, walls)
end

local function is_wall(p)
	local local_pos = p - go.get_position("/Background")
	local x, y = math.floor(local_pos.x / TILE) + 1, math.floor(local_pos.y / TILE) + 1
	local left, bottom, w, h = tilemap.get_bounds(map)
	return x >= left and y >= bottom and x < left+w and y < bottom+h
		and tilemap.get_tile(map, "Floor", x, y) == 1
end

local function fits(p, n, t, other)
	if other and dot(n, other.n) == 1 and math.abs(dot(p - other.p, n)) < 1
		and math.abs(dot(p - other.p, t)) < 2 * half then return false end
	local span = math.max(0, half - 2)
	local steps = math.max(1, math.ceil(2 * span / (TILE / 2)))
	for i = 0, steps do
		local offset = span * (2 * i / steps - 1)
		local edge = p + t * offset
		if not is_wall(edge - n * 2) then return false end
		-- Cast from the free side to reject protrusions and blocked exits.
		local face = M.cast(edge + n * 3, edge - n * 3)
		if not face or dot(face.normal, n) < 0.99 or M.cast(edge + n * 2, edge + n * 84) then
			return false
		end
	end
	return true
end

function M.place(index, hit)
	local n = hit.normal
	local t = tangent(n)
	if not is_wall(hit.position - n * 2) then return end
	local phase = math.ceil(2 * half / TILE) % 2 * TILE / 2
	local along = (dot(hit.position - go.get_position("/Background"), t) - phase) % TILE
	local nearest = along < TILE / 2 and -along or TILE - along
	for _, shift in ipairs({ nearest, nearest <= 0 and nearest + TILE or nearest - TILE }) do
		if math.abs(shift) > half then break end
		local p = hit.position + t * shift
		if fits(p, n, t, slots[3-index]) then
			slots[index] = { p = p, n = n, t = t }
			local center = p + n * math.max(0, depth - 1)
			center.z = 0.2
			go.set_position(center, ids[index])
			go.set_rotation(vmath.quat_rotation_z(math.atan2(-n.y, -n.x)), ids[index])
			msg.post(ids[index] .. "#sprite", "enable")
			return
		end
	end
end

-- The two player circles have radius 24 and centres 33 units apart.
local function extent(axis, player)
	return player and (24 + 16.5 * math.abs(axis.y)) or 0
end

function M.cross(a, b, velocity, player)
	if not (slots[1] and slots[2]) then return end
	for index, entry in ipairs(slots) do
		local exit = slots[3-index]
		local inward = -dot(velocity, entry.n)
		local d = dot(a - entry.p, entry.n) - extent(entry.n, player)
		local travel = dot(a - b, entry.n)
		if inward > 0 and travel > 0 and d >= -1 and d <= travel + 0.01 then
			local f = math.max(0, math.min(1, d / travel))
			local offset = dot(a + (b-a)*f - entry.p, entry.t)
			-- For a one-tile opening, use the centre of the taller player collider.
			if math.abs(offset) <= half then
				local limit = math.max(0, half - extent(exit.t, player))
				local pos = exit.p + exit.n * (extent(exit.n, player) + 1)
					- exit.t * math.max(-limit, math.min(limit, offset))
				pos.z = a.z
				return pos, exit.n * inward - exit.t * dot(velocity, entry.t), f
			end
		end
	end
end

return M
