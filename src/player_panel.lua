local gfx_imagefonts = require('src.gfx_imagefonts')
local gfx_tile_sheet_1 = require('src.gfx_tile_sheet_1')

local player_panel = {
  texture = gfx_tile_sheet_1.texture,
  quad = love.graphics.newQuad(0, 0, 128, 32, 128, 128),
  quad1 = love.graphics.newQuad(0, 0, 8, 32, 128, 128),
  quad2 = love.graphics.newQuad(120, 0, 8, 32, 128, 128),
  x = 0,
  y = 0
}

function player_panel:paint()
  love.graphics.draw(self.texture, self.quad1, self.x, self.y)
  love.graphics.draw(self.texture, self.quad1, self.x + 8, self.y)
  love.graphics.draw(self.texture, self.quad, self.x + 16, self.y)
  love.graphics.draw(self.texture, self.quad2, self.x + 144, self.y)
  love.graphics.draw(self.texture, self.quad2, self.x + 152, self.y)
  love.graphics.setFont(gfx_imagefonts[1])
  if math.floor(love.timer.getTime( ) * 2) % 2 == 0 then
    love.graphics.printf('PRESS START', self.x, self.y + 12, 160, 'center')
  end
end

function player_panel:new(o)
  o = o or {}
  setmetatable(o, self)
  self.__index = self
  return o
end

return player_panel
