--- @module src.window
-- A single view of the game world or submenus.
local window = {
  width = 320,
  height = 240,
  xorigin = 0,
  yorigin = 0,
  xpos = 0,
  ypos = 0
}

function window:paint_objects(t)
  for _, o in ipairs(t) do
    o:paint(-self.xorigin, -self.yorigin)  -- TODO: Offset this by the window origin.
  end
end

function window:paint_text_centered(s)
  love.graphics.setFont(self.font)
  love.graphics.printf(s, 0, self.height / 2, self.width, 'center')
end

function window:new(o)
  o = o or {}
  setmetatable(o, self)
  self.__index = self
  return o
end

return window
