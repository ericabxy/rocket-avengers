local gfx_imagefonts = require('src.gfx_imagefonts')

local scoreboard = {
  highest_score = 100000, 
  score1 = 0,
  score2 = 0,
}

function scoreboard:paint()
  love.graphics.setFont(gfx_imagefonts[2])
  love.graphics.printf('HI-SCORE ' .. self.highest_score, 0, 0, 320, 'center')
end

function scoreboard:new(o)
  o = o or {}
  setmetatable(o, self)
  self.__index = self
  return o
end

return scoreboard
