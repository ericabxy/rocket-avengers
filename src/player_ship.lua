local _ = require('src.const_libretro')
local gfx_player_red = require('src.gfx_player_red')
local gfx_player_white = require('src.gfx_player_white')
local sprite = require('src.sprite')

local LEFT, TOP, RIGHT, BOTTOM = 10, 15, 310, 195
local REDSHIP = 'red'
local WHITESHIP = 'white'
local FRAMELEFT2 = -2
local FRAMELEFT1 = -1
local FRAMECENTER = 0
local FRAMERIGHT1 = 1
local FRAMERIGHT2 = 2
local POWERUPSTATE1 = 1
local POWERUPSTATE2 = 2
local POWERUPSTATE3 = 3
local MAXPOWERUP = 3

local player_ship = sprite:new{
  texture = gfx_player_red.texture,
  quad = gfx_player_red.quads_state1[FRAMECENTER],
  quads = gfx_player_red.quads_state1,
  powerup_state = POWERUPSTATE1,
  animation_frame = FRAMECENTER,
  shipcolor = REDSHIP,
  xspeed = 100,
  yspeed = 100,
  ox = -8,
  oy = -8,
}

function player_ship:change_color(c)
  if c == WHITESHIP then
    self.texture = gfx_player_white.texture
    if self.powerup_state == POWERUPSTATE1 then self.quads = gfx_player_white.quads_state1 end
    if self.powerup_state == POWERUPSTATE2 then self.quads = gfx_player_white.quads_state2 end
    if self.powerup_state == POWERUPSTATE3 then self.quads = gfx_player_white.quads_state3 end
    self.quad = self.quads[self.animation_frame]
    self.shipcolor = WHITESHIP
  elseif c == REDSHIP then
    self.texture = gfx_player_red.texture
    if self.powerup_state == POWERUPSTATE1 then self.quads = gfx_player_red.quads_state1 end
    if self.powerup_state == POWERUPSTATE2 then self.quads = gfx_player_red.quads_state2 end
    if self.powerup_state == POWERUPSTATE3 then self.quads = gfx_player_red.quads_state3 end
    self.quad = self.quads[self.animation_frame]
    self.shipcolor = REDSHIP
  end
end

function player_ship:control(dt)
  if self.controller_number < 1 or self.controller_number > 8 then return end
  if love.joystick.isDown(self.controller_number, RETRO_DEVICE_ID_JOYPAD_LEFT) then
    self.x = self.x - dt * self.xspeed
  elseif love.joystick.isDown(self.controller_number, RETRO_DEVICE_ID_JOYPAD_RIGHT) then
    self.x = self.x + dt * self.xspeed
  end
  if love.joystick.isDown(self.controller_number, RETRO_DEVICE_ID_JOYPAD_UP) then
    self.y = self.y - dt * self.yspeed
  elseif love.joystick.isDown(self.controller_number, RETRO_DEVICE_ID_JOYPAD_DOWN) then
    self.y = self.y + dt * self.yspeed
  end
  if self.x > RIGHT then self.x = RIGHT elseif self.x < LEFT then self.x = LEFT end
  if self.y > BOTTOM then self.y = BOTTOM elseif self.y < TOP then self.y = TOP end
end

function player_ship:power_up()
  if self.powerup_state < MAXPOWERUP then
    self.powerup_state = self.powerup_state + 1
    if self.shipcolor == REDSHIP then
      if self.powerup_state == POWERUPSTATE1 then self.quads = gfx_player_red.quads_state1 end
      if self.powerup_state == POWERUPSTATE2 then self.quads = gfx_player_red.quads_state2 end
      if self.powerup_state == POWERUPSTATE3 then self.quads = gfx_player_red.quads_state3 end
      self.quad = self.quads[self.animation_frame]
    elseif self.shipcolor == WHITESHIP then
      if self.powerup_state == POWERUPSTATE1 then self.quads = gfx_player_white.quads_state1 end
      if self.powerup_state == POWERUPSTATE2 then self.quads = gfx_player_white.quads_state2 end
      if self.powerup_state == POWERUPSTATE3 then self.quads = gfx_player_white.quads_state3 end
      self.quad = self.quads[self.animation_frame]
    end
  end
end

-- Constructor.
function player_ship:new(o)
  o = o or {}
  setmetatable(o, self)
  self.__index = self
  return o
end

return player_ship
