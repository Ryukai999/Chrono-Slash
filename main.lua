local Player = require("src.player")

function love.load()
    love.graphics.setDefaultFilter("nearest", "nearest")
    Player:load()
end

function love.update(dt)
    Player:update(dt)
end

function love.draw()
    Player:draw()
end

function love.mousepressed(x, y, button)
    Player:mousepressed(x, y, button)
end
