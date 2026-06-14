local gfx_tile_sheet_1 = {
  texture = love.graphics.newImage('share/chasersgaming_asset_pack_space_shooter_sms_tile_sheet_1.png'),
  asteroids = {
    large = love.graphics.newQuad(16, 104, 24, 24, 128, 128),
    medium = love.graphics.newQuad(0, 104, 16, 16, 128, 128),
    small = love.graphics.newQuad(0, 120, 8, 8, 128, 128),
  },
  spaces = {
    love.graphics.newQuad(16, 80, 8, 8, 128, 128),
    love.graphics.newQuad(16, 88, 8, 8, 128, 128)
  }
}

return gfx_tile_sheet_1
