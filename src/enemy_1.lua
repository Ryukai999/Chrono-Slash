local enemy1 = {}

function enemy1:load()
    self.list = {}
    self.sheet = love.graphics.newImage("Sprites&tiles/enemy_1.png")
    self.frames = {}

    for i = 0, 5 do
        self.frames[i + 1] = love.graphics.newQuad(i * 32, 0, 32, 32, self.sheet:getDimensions())
    end
end

function enemy1:update(dt, playerX, playerY)
    for i = #self.list, 1, -1 do
        local e = self.list[i]

        local moveAngle = math.atan2(playerY - e.y, playerX - e.x)
        e.angle = moveAngle + math.pi / 2
        e.x = e.x + math.cos(moveAngle) * e.speed * dt
        e.y = e.y + math.sin(moveAngle) * e.speed * dt
        e.animTimer = e.animTimer + dt

        if e.flashTimer > 0 then
            e.flashTimer = e.flashTimer - dt
        end

        if e.hitTimer > 0 then
            e.hitTimer = e.hitTimer - dt
        end


        if e.hp <= 0 then
            table.remove(self.list, i)
        end

        if e.animTimer >= 0.1 then
            e.currentFrame = e.currentFrame + 1
            if e.currentFrame > #self.frames then
                e.currentFrame = 1
            end
            e.animTimer = 0
        end
    end
end

function enemy1:spawn(x, y)
    local e = {
        x = x,
        y = y,
        speed = 130,
        hp = 3,
        angle = 0,
        animTimer = 0,
        currentFrame = 1,
        flashTimer = 0,
        hitTimer = 0
    }
    table.insert(self.list, e)
end

function enemy1:draw()
    for _, e in ipairs(self.list) do
        if e.flashTimer > 0 then
            love.graphics.setColor(1, 0.25, 0.25)
        end

        love.graphics.draw(self.sheet, self.frames[e.currentFrame], e.x, e.y, e.angle, 3, 3, 16, 16)

        love.graphics.setColor(1, 1, 1)
    end
end

function enemy1:checkHit(slashX, slashY, slashRadius, damage)
    for i = #self.list, 1, -1 do
        local e = self.list[i]
        local dx = e.x - slashX
        local dy = e.y - slashY
        local distance = math.sqrt(dx * dx + dy * dy)
       



        if distance < slashRadius and e.hitTimer <= 0 then
            e.hp = e.hp - damage
            e.flashTimer = 0.1
            e.hitTimer = 0.2
            local pushAngle = math.atan2(dy, dx)
            local pushDistance = 70
            e.x = e.x + math.cos(pushAngle) * pushDistance
            e.y = e.y + math.sin(pushAngle) * pushDistance
            if e.hp <= 0 then
                table.remove(self.list, i)
            end
        end
    end
end

return enemy1