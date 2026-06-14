local tracks = {
  love.audio.newSource('share/chasersgaming_gravity.ogg', 'stream'),
}
tracks[1]:setLooping(true)

--- Module table.
local sfx_background_music = {}

function sfx_background_music.play()
  if not tracks[1]:isPlaying() then love.audio.play(tracks[1]) end
end

function sfx_background_music.stop()
  if tracks[1]:isPlaying() then love.audio.stop(tracks[1]) end
end

return sfx_background_music
