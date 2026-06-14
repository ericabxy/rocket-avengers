local gfx_tile_sheet_1 = require('src.gfx_tile_sheet_1')

local canvas = love.graphics.newCanvas(320, 256)
love.graphics.setCanvas(canvas)
for y = 0, 256, 16 do
  love.graphics.draw(gfx_tile_sheet_1.texture, gfx_tile_sheet_1.spaces[1], 8, y)
  love.graphics.draw(gfx_tile_sheet_1.texture, gfx_tile_sheet_1.spaces[1], 304, y)
  love.graphics.draw(gfx_tile_sheet_1.texture, gfx_tile_sheet_1.spaces[2], 8, y + 8)
  love.graphics.draw(gfx_tile_sheet_1.texture, gfx_tile_sheet_1.spaces[2], 304, y + 8)
end
love.graphics.setCanvas()

local space = {
  x = 0,
  y = 0
}

function space:paint()
  love.graphics.draw(canvas, math.floor(self.x), math.floor(self.y))
end

function space:new(o)
  o = o or {}
  setmetatable(o, self)
  self.__index = self
  return o
end

return space
