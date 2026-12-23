local Player = require("src.player")
local enemy1 = require("src.enemy_1")

function love.load()
    love.graphics.setDefaultFilter("nearest", "nearest")
    Player:load()
    enemy1:load()
    enemy1:spawn(300, 300)
end

function love.update(dt)
    Player:update(dt)
    enemy1:update(dt, Player.x, Player.y)

    
    local slashHitBox = Player:getSlashHitBox()
    if slashHitBox.radius > 0 then
        
        enemy1:checkHit(slashHitBox.x, slashHitBox.y, slashHitBox.radius, 1)
    end
end

function love.draw()
    Player:draw()
    enemy1:draw()
end

function love.mousepressed(x, y, button)
    Player:mousepressed(x, y, button)
end


function love.keypressed(key)
    if key == "space" then
        enemy1:spawn(math.random(100, 700), math.random(100, 500))
    end
end
