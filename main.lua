function love.load()
    love.graphics.setDefaultFilter("nearest", "nearest")

    player = {
        x = 100,
        y = 100,
        speed = 300,
        angle = 0,
        frames = {},
        currentFrame = 1,
        animTimer = 0
    }

    slash = {
        active = false,
        frames = {},
        currentFrame = 1,
        animTimer = 0,
        sheet = love.graphics.newImage("Sprites&tiles/slashfx.png")
    }

    for i = 0,2 do
        slash.frames [i + 1] = love.graphics.newQuad(i * 32, 0, 32, 32, slash.sheet:getDimensions())
    end

    player.sheet = love.graphics.newImage("Sprites&tiles/Player.png")
    for i = 0, 5 do
        player.frames[i + 1] = love.graphics.newQuad(i * 32, 0, 32, 32, player.sheet:getDimensions())
    end
end

function love.update(dt)
    local dx, dy = 0, 0
    if love.keyboard.isDown("w") then dy = dy - 1 end
    if love.keyboard.isDown("s") then dy = dy + 1 end
    if love.keyboard.isDown("a") then dx = dx - 1 end
    if love.keyboard.isDown("d") then dx = dx + 1 end

    if dx ~= 0 or dy ~= 0 then
        local length = math.sqrt(dx * dx + dy * dy)
        dx = dx / length
        dy = dy / length

        player.animTimer = player.animTimer + dt
        if player.animTimer >= 0.1 then
            player.animTimer = 0
            player.currentFrame = player.currentFrame + 1
            if player.currentFrame > 6 then
                player.currentFrame = 1
            end
        end
    else
        player.currentFrame = 1
        player.animTimer = 0
    end

    player.x = player.x + dx * player.speed * dt
    player.y = player.y + dy * player.speed * dt

    local mouseX, mouseY = love.mouse.getPosition()
    player.angle = math.atan2(mouseY - player.y, mouseX - player.x) + math.pi / 2

    if slash.active then

        slash.animTimer = slash.animTimer + dt
        if slash.animTimer >= 0.06 then 
            slash.animTimer = 0
            slash.currentFrame = slash.currentFrame + 1
            if slash.currentFrame > 3 then
                slash.active = false
            end
        end  
    end
end

function love.draw()
    love.graphics.draw(
        player.sheet,
        player.frames[player.currentFrame],
        player.x,
        player.y,
        player.angle,
        3,
        3,
        16,
        16
    )

    if slash.active then
        love.graphics.draw(slash.sheet, slash.frames[slash.currentFrame], player.x, player.y, player.angle, 3, 3, 16, 26)
    end
end

function love.mousepressed(x, y, button)

    if button == 1 and not slash.active then
        slash.active = true
        slash.currentFrame = 1
        slash.animTimer = 0
    end 
end