local gfx_tile_sheet_1 = require('src.gfx_tile_sheet_1')
local sprite = require('src.sprite')

local asteroid = sprite:new{
  texture = gfx_tile_sheet_1.texture,
  quad = gfx_tile_sheet_1.asteroids.large,
  hitpoints = 50,
  ox = -12,
  oy = -12,
}

-- Constructor.
function asteroid:new(o)
  o = o or {}
  setmetatable(o, self)
  self.__index = self
  return o
end

return asteroid
