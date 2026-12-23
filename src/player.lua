local Slash = require("src.slash")
local Player = {}

function Player:load()
    self.x = 100
    self.y = 100
    self.speed = 300
    self.angle = 0
    self.frames = {}
    self.currentFrame = 1
    self.animTimer = 0
    self.sheet = love.graphics.newImage("Sprites&tiles/Player.png")

    for i = 0, 5 do
        self.frames[i + 1] = love.graphics.newQuad(i * 32, 0, 32, 32, self.sheet:getDimensions())
    end

    Slash:load()
end

function Player:update(dt)
    local dx, dy = 0, 0
    if love.keyboard.isDown("w") then dy = dy - 1 end
    if love.keyboard.isDown("s") then dy = dy + 1 end
    if love.keyboard.isDown("a") then dx = dx - 1 end
    if love.keyboard.isDown("d") then dx = dx + 1 end

    if dx ~= 0 or dy ~= 0 then
        local length = math.sqrt(dx * dx + dy * dy)
        dx = dx / length
        dy = dy / length

        self.animTimer = self.animTimer + dt
        if self.animTimer >= 0.1 then
            self.animTimer = 0
            self.currentFrame = self.currentFrame + 1
            if self.currentFrame > 6 then
                self.currentFrame = 1
            end
        end
    else
        self.currentFrame = 1
        self.animTimer = 0
    end

    self.x = self.x + dx * self.speed * dt
    self.y = self.y + dy * self.speed * dt

    local mouseX, mouseY = love.mouse.getPosition()
    self.angle = math.atan2(mouseY - self.y, mouseX - self.x) + math.pi / 2

    Slash:update(dt)
end

function Player:draw()
    love.graphics.draw(
        self.sheet,
        self.frames[self.currentFrame],
        self.x, self.y,
        self.angle,
        3, 3,
        16, 16
    )
    Slash:draw(self.x, self.y, self.angle)
end

function Player:mousepressed(x, y, button)
    if button == 1 then
        Slash:trigger()
    end
end

function Player:getSlashHitBox()
    return Slash:getHitBox(self.x, self.y, self.angle)
end

return Player
