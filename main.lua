hs = 0

function love.load()
  F = love.graphics.newFont(64)
  FF = love.graphics.newFont(24)
  cur = 0
  player = {
    x = 50,
    y = 390,
    rad = 10,
    seg = 100,
    vy = 750
  }

  wallv = 300
  uwall = {}
  lwall = {}

  for i = 1,12 do
    up = (love.math.random(0, 1) == 1)

    table.insert(uwall, {x = (i - 1) * 100, safe = up})
    table.insert(lwall, {x = (i - 1) * 100, safe = not up})
  end

  for i = 1,6 do
    uwall[i].safe = false
    lwall[i].safe = true
  end

  G = -1
  over = false
end

function love.update(dt)

  if over then
    hs = math.max(hs, cur)
    return
  end

  math.randomseed(math.random(1,10000))

  if uwall[1].x <= -100 then
    table.remove(uwall, 1);
    table.remove(lwall, 1);
    cur = cur + 1

    up = (love.math.random(0, 1) == 1)

    table.insert(uwall, {x = uwall[11].x + 100, safe = up})
    table.insert(lwall, {x = lwall[11].x + 100, safe = not up})
  end

  if G == 1 then
    player.y = math.max(210, player.y - player.vy * dt)
  else
    player.y = math.min(390, player.y + player.vy * dt)
  end

  for i = 1,12 do
    uwall[i].x = uwall[i].x - wallv * dt
    lwall[i].x = lwall[i].x - wallv * dt
  end

  if player.y == 210 then
    if (uwall[1].x <= 50 and not uwall[1].safe and uwall[1].x + 100 >= 50) then
      over = true
    end
    if (uwall[2].x <= 50 and not uwall[2].safe  and uwall[2].x + 100 >= 50) then
      over = true
    end
    if (uwall[3].x <= 50 and not uwall[3].safe  and uwall[3].x + 100 >= 50) then
      over = true
    end
  elseif player.y == 390 then
    if (lwall[1].x <= 50 and not lwall[1].safe  and lwall[1].x + 100 >= 50) then
      over = true
    end
    if (lwall[2].x <= 50 and not lwall[2].safe  and lwall[2].x + 100 >= 50) then
      over = true
    end
    if (lwall[3].x <= 50 and not lwall[3].safe  and lwall[3].x + 100 >= 50) then
      over = true
    end
  end



end

function love.draw()

  if over then
    love.graphics.setFont(F)
    love.graphics.setColor(1, 0.2, 0.2)
    love.graphics.printf("GAME OVER", 0, 260, 1000, "center")

    love.graphics.setFont(FF)
    love.graphics.setColor(1, 0.2, 0.2)
    love.graphics.printf("Score: " .. cur .. "  |  High Score: " .. hs, 0, 350, 1000, "center")
    love.graphics.printf("Press r to Play Again", 0, 480, 1000, "center")

  end

  for i = 1,12 do
    if uwall[i].safe then
      love.graphics.setColor(0.2, 0.8, 0.2)
      love.graphics.rectangle("fill", uwall[i].x, 150, 100, 50)

      love.graphics.setColor(0.9, 0.2, 0.2)
      love.graphics.rectangle("fill", lwall[i].x, 400, 100, 50)
    else
      love.graphics.setColor(0.9, 0.2, 0.2)
      love.graphics.rectangle("fill", uwall[i].x, 150, 100, 50)

      love.graphics.setColor(0.2, 0.8, 0.2)
      love.graphics.rectangle("fill", lwall[i].x, 400, 100, 50)
    end
  end

  love.graphics.setColor(1, 1, 1)
  love.graphics.circle("fill", player.x, player.y, player.rad, player.seg)
end

function love.keypressed(key)
  if (key == "space" and (player.y == 210 or player.y == 390)) then
    G = G * -1
  end

  if (key == "r" and over) then
    love.load()
  end
end
