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
    end
end

function Slash:trigger()
    if not self.active then
        self.active = true
        self.currentFrame = 1
        self.animTimer = 0
    end
end

return Slash
