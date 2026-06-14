local _ = require('src.const_libretro')
local asteroid = require('src.asteroid')
local player_panel = require('src.player_panel')
local player_ship = require('src.player_ship')
local scoreboard = require('src.scoreboard')
local space = require('src.space')
local window = require('src.window')

local stage_spawns = {
  [20] = 80,
  [50] = 100,
  [100] = 120,
  [110] = 140,
  [120] = 160
}
local STAGESPEED = 60
local STAGELENGTH = 256
local PLAYER_ONE = 1
local PLAYER_TWO = 2
local mainscreen = window:new()
local asteroids = {}
local players = {}
local scoreboard0 = scoreboard:new()
local panel1 = player_panel:new{ x = 0, y = 208 }
local panel2 = player_panel:new{ x = 160, y = 208 }
local spacebackground = space:new()
local progress = 0

function love.update(dt)
  progress = (progress + dt * STAGESPEED) % STAGELENGTH 
  for _, o in pairs(players) do
    o:control(dt)
  end
  spacebackground.y = progress % 16 - 16
end

function love.draw()
  spacebackground:paint()
  scoreboard0:paint()
  mainscreen:paint_objects(players)
  panel1:paint()
  panel2:paint()
end

function love.joystickpressed(n, b)
  n, b = n + 1, b + 1
  if n == PLAYER_ONE and b == RETRO_DEVICE_ID_JOYPAD_START and not players[PLAYER_ONE] then
    players[PLAYER_ONE] = player_ship:new{ x = 120, y = 180, controller_number = PLAYER_ONE }
    players[1]:power_up()
    players[1]:power_up()
  elseif n == PLAYER_TWO and b == RETRO_DEVICE_ID_JOYPAD_START and not players[PLAYER_TWO] then
    players[PLAYER_TWO] = player_ship:new{ x = 120, y = 180, controller_number = PLAYER_TWO }
    players[2]:change_color('white')
    players[2]:power_up()
    players[2]:power_up()
  end
end
