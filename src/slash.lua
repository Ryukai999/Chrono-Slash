local Slash = {}

function Slash:load()
    self.active = false
    self.frames = {}
    self.currentFrame = 1
    self.animTimer = 0
    self.sheet = love.graphics.newImage("Sprites&tiles/slashfx.png")

    for i = 0, 2 do
        self.frames[i + 1] = love.graphics.newQuad(i * 32, 0, 32, 32, self.sheet:getDimensions())
    end
end

function Slash:update(dt)
    if self.active then
        self.animTimer = self.animTimer + dt
        if self.animTimer >= 0.06 then
            self.animTimer = 0
            self.currentFrame = self.currentFrame + 1
            if self.currentFrame > 3 then
                self.active = false
            end
        end
    end
end

function Slash:draw(x, y, angle)
    if self.active then
        love.graphics.draw(self.sheet, self.frames[self.currentFrame], x, y, angle, 3, 3, 16, 26)

        local hb = self:getHitBox(x, y, angle)
        love.graphics.setColor(1, 0, 0, 0.5)
        love.graphics.circle("line", hb.x, hb.y, hb.radius)
        love.graphics.setColor(1, 1, 1)
    end
end

function Slash:trigger()
    if not self.active then
        self.active = true
        self.currentFrame = 1
        self.animTimer = 0
    end
end

function Slash:getHitBox(playerX, playerY, playerAngle)
    if self.active then
        local offsetX = math.cos(playerAngle - math.pi / 2) * 50
        local offsetY = math.sin(playerAngle - math.pi / 2) * 50
        return {
            x = playerX + offsetX,
            y = playerY + offsetY,
            radius = 45
        }
    else
        return { x = 0, y = 0, radius = 0 }
    end
end

return Slash
