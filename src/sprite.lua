local sprite = {
  texture = nil,
  quad = nil,
  x = 0,
  y = 0,
  ox = 0,
  oy = 0,
}

function sprite:paint(ox, oy)
  ox, oy = ox or 0, oy or 0
  love.graphics.draw(
    self.texture,
    self.quad,
    math.floor(ox + self.ox + self.x),
    math.floor(oy + self.oy + self.y)
  )
end

-- Constructor.
function sprite:new(o)
  o = o or {}
  setmetatable(o, self)
  self.__index = self
  return o
end

return sprite
