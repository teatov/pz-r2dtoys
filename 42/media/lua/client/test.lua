local function onKeyPressed(key)
  if key == Keyboard.KEY_T then
    local player = getPlayer()
    if player then
      player:Say("test :)")
      print(":))))))")
    end
  end
end

Events.OnKeyStartPressed.Add(onKeyPressed)
