local enemy1 = {}

function enemy1:load()
    self.list = {}
    self.sheet = love.graphics.newImage("Sprites&tiles/enemy_1.png")
    self.frames = {}

    for i = 0, 5 do
        self.frames[i + 1] = love.graphics.newQuad(i * 32, 0, 32, 32, self.sheet:getDimensions())
    end
end

function enemy1:spawn (x, y)


    local e = {
        x = x,
        y = y,
        speed = 200,
        hp = 3,
        angle = 0,
        animTimer = 0,
        currentFrame = 1


}
table.insert(self.list, e)
end