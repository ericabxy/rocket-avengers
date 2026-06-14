local sprites = {
  love.graphics.newQuad(0, 88, 16, 16, 128, 128),
  love.graphics.newQuad(16, 88, 16, 16, 128, 128),
  love.graphics.newQuad(32, 88, 16, 16, 128, 128),
  love.graphics.newQuad(48, 88, 16, 16, 128, 128),
  love.graphics.newQuad(64, 88, 16, 16, 128, 128),
  love.graphics.newQuad(80, 88, 16, 16, 128, 128),
  love.graphics.newQuad(96, 88, 16, 16, 128, 128),
  love.graphics.newQuad(112, 88, 16, 16, 128, 128),
  love.graphics.newQuad(112, 104, 16, 16, 128, 128)
}

return {
  texture = love.graphics.newImage('share/chasersgaming_asset_pack_space_shooter_sms_sprite_sheet.png'),
  quads_state1 = {
    [-2] = sprites[1], 
    [-1] = sprites[1], 
    [0] = sprites[1], 
    [1] = sprites[1], 
    [2] = sprites[1] 
  },
  quads_state2 = {
    [-2] = sprites[4], 
    [-1] = sprites[3], 
    [0] = sprites[2], 
    [1] = sprites[3], 
    [2] = sprites[5] 
  },
  quads_state3 = {
    [-2] = sprites[9], 
    [-1] = sprites[7], 
    [0] = sprites[6], 
    [1] = sprites[7], 
    [2] = sprites[8] 
  }
}
