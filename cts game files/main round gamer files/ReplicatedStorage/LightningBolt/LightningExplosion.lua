-- Script path: game:GetService("ReplicatedStorage").LightningBolt.LightningExplosion
-- Decompile time: 25.77 ms

local Parent = require(script.Parent)
local LightningSparks = require(script.Parent:WaitForChild("LightningSparks"))
local new = Random.new

function RandomVectorOffsetBetween(a1, a2, a3)
    -- Line: 9
    -- upvalues: new (val)
    -- types: a1: vector, a2: number, a3: number
    return ((CFrame.new(Vector3.new(0, 0, 0), a1)) * CFrame.Angles(0, 0, new():NextNumber(0, 6.283185307179586)) * CFrame.Angles(math.acos(((new()):NextNumber(math.cos(a3), (math.cos(a2))))), 0, 0)).LookVector
end

local u14 = {}
local u15 = {__type = "LightningExplosion"}
u15.__index = u15

local function newExplosionBolt(a1) -- Line: 31; upvalues: new (val), Parent (val), LightningSparks (val)
    local v1 = {}
    local v2 = {}
    local WorldPosition = a1.Attachment.WorldPosition
    local v3 = RandomVectorOffsetBetween(a1.UpVector, 1.1344640137963142, 1.3962634015954636)
    v1.WorldPosition = WorldPosition
    v1.WorldAxis = v3
    local v4 = a1.Attachment.WorldPosition
        + v1.WorldAxis * new():NextNumber(20, 40) * 1.4 * a1.Size
    v3 = RandomVectorOffsetBetween(-a1.UpVector, 1.2217304763960306, 1.9198621771937625)
    v2.WorldPosition = v4
    v2.WorldAxis = v3
    v4 = Parent.new(v1, v2, 10)
    v4.AnimationSpeed = 0
    v4.Thickness = 1
    v4.Color = a1.BoltColor
    v4.PulseLength = 0.8
    v4.ColorOffsetSpeed = 20
    v4.Frequency = 2
    local v5 = 4 * a1.Size
    v4.MinRadius = 0
    v4.MaxRadius = v5
    v4.FadeLength = 0.4
    v4.PulseSpeed = 5
    v4.MinThicknessMultiplier = 0.7
    v4.MaxThicknessMultiplier = 1
    v3 = LightningSparks.new(v4, 5)
    v3.MinDistance = 7.5
    v3.MaxDistance = 10
    v4.Velocity = (v2.WorldPosition - v1.WorldPosition).Unit * 0.1 * a1.Size

    table.insert(a1.Bolts, v4)
end

function u15.new(a1, a2, a3, a4, a5, a6)
    -- Line: 56
    -- upvalues: u14 (val), u15 (val), newExplosionBolt (val)
    -- types: a1: vector, a2: number?, a3: number?, a6: vector?
    local v1
    local v2 = {Size = a2 and math.clamp(a2, 0, 1) or 1, NumBolts = a3 or 14}
    v2.Color = a4 or ColorSequence.new(Color3.new(1, 0, 0), Color3.new(0, 0, 1))
    v2.BoltColor = a5 or Color3.new(0.3, 0.3, 1)
    v2.UpVector = a6 or Vector3.new(0, 1, 0)
    local CurrentCamera = workspace.CurrentCamera
    local Part = Instance.new("Part")
    Part.Name = "LightningExplosion"
    Part.Anchored = true
    Part.CanCollide = false
    Part.Locked = true
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)
    Part.CFrame = (CFrame.new(a1 + Vector3.new(0, 0.5, 0), a1 + Vector3.new(0, 0.5, 0) + v2.UpVector))
        * CFrame.new(Vector3.new(0, 0, 0), (Vector3.new(0, 1, 0))):Inverse()
    Part.Parent = CurrentCamera
    local v3 = Instance.new("Attachment")
    v3.CFrame = CFrame.identity
    v3.Parent = Part
    local v4 = script.ExplosionBrightspot:Clone()
    local v5 = script.GlareEmitter:Clone()
    local v6 = script.PlasmaEmitter:Clone()
    local v7 = math.clamp(v2.Size, 0, 1)
    v5.Size = NumberSequence.new(v7 * 30)
    v6.Size = NumberSequence.new(v7 * 18)
    v6.Speed = NumberRange.new(v7 * 100)
    v4.Parent = v3
    v5.Parent = v3
    v6.Parent = v3
    local Color = v2.Color

    if typeof(Color) ~= "Color3" then
        local v8, v9
        v5.Color = Color
        v6.Color = Color
        local Keypoints = Color.Keypoints
        v1 = #Keypoints

        for i = 1, v1 do
            v8, _, v9 = Keypoints[i].Value:ToHSV()
            Keypoints[i] = (ColorSequenceKeypoint.new(Keypoints[i].Time, Color3.fromHSV(v8, 0.5, v9)))
        end

        v4.Color = ColorSequence.new(Keypoints)
    else
        local v10
        local v11 = ColorSequence.new(Color)
        v1 = ColorSequence.new(Color)
        v5.Color = v11
        v6.Color = v1
        v11, _, v10 = Color:ToHSV()
        v4.Color = ColorSequence.new(Color3.fromHSV(v11, 0.5, v10))
    end

    v4.Enabled = true
    v5.Enabled = true
    v6.Enabled = true
    v2.Bolts = {}
    v2.Attachment = v3
    v2.Part = Part
    v2.StartT = workspace.DistributedGameTime
    v2.RefIndex = #u14 + 1

    setmetatable(v2, u15)

    local NumBolts = v2.NumBolts

    for j = 1, NumBolts do
        coroutine.wrap(newExplosionBolt)(v2)
    end

    u14[v2.RefIndex] = v2

    return v2
end

local u19 = {}

function u19.Size(a1, a2, a3) -- Line: 131
    local Attachment0, Attachment1
    local v1 = tonumber(a3)

    if not v1 then
        return
    end

    if math.clamp(v1, 0, 1) ~= v1 then
        a1.Size = math.clamp(v1, 0, 1)
        return
    end

    for i, v in ipairs(a1.Bolts) do
        v.MaxRadius = 4 * v1
        Attachment0 = v.Attachment0
        Attachment1 = v.Attachment1
        Attachment1.WorldPosition = Attachment1.WorldPosition / a2 * v1
    end

    local GlareEmitter = a1.Attachment:FindFirstChild("GlareEmitter")
    local PlasmaEmitter = a1.Attachment:FindFirstChild("PlasmaEmitter")

    if GlareEmitter and GlareEmitter:IsA("ParticleEmitter") then
        GlareEmitter.Size = NumberSequence.new(30 * v1)
    end

    if PlasmaEmitter and PlasmaEmitter:IsA("ParticleEmitter") then
        PlasmaEmitter.Size = NumberSequence.new(18 * v1)
        PlasmaEmitter.Speed = NumberRange.new(100 * v1)
    end
end

function u19.NumBolts(a1, a2, a3) -- Line: 155; upvalues: newExplosionBolt (val)
    local v1 = tonumber(a3)

    if v1 then
        local v2 = v1 - a2

        if math.round(v2) ~= 0 then
            local v3
            local v4 = math.round(v1 - a2)

            if v4 < 0 then
                v4 = -v4
            end

            if math.round(v1) == 0 then
                for i, v in ipairs(a1.Bolts) do
                    v:Destroy()
                end

                table.clear(a1.Bolts)
            end

            if a2 < v1 then
                for j = 1, v4 do
                    coroutine.wrap(newExplosionBolt)(a1)
                end

                return
            end

            v2 = #a1.Bolts
            local v5 = v4 - 1

            for i2 = 0, v5 do
                v3 = v2 - i2
                a1.Bolts[v3]:Destroy()
                table.remove(a1.Bolts, v3)
            end
        end
    end
end

function u19.BoltColor(a1, a2, a3) -- Line: 180
    if typeof(a3) ~= "Color3" and typeof(a3) ~= "ColorSequence" then
        return
    end

    for i, v in ipairs(a1.Bolts) do
        v.Color = a3
    end
end

function u19.Color(a1, a2, a3) -- Line: 187
    local v1, v2, v3
    local ExplosionBrightspot = a1.Attachment:FindFirstChild("ExplosionBrightspot")
    local v4 = a1.Attachment:FindFirstChild("GlareEmitter"):Clone()
    local v5 = a1.Attachment:FindFirstChild("PlasmaEmitter"):Clone()

    if typeof(a3) == "Color3" then
        local v6
        local v7 = ColorSequence.new(a3)

        if v4 and v4:IsA("ParticleEmitter") then
            v4.Color = v7
        end

        if v5 and v5:IsA("ParticleEmitter") then
            v5.Color = v7
        end

        v3, _, v6 = a3:ToHSV()

        if ExplosionBrightspot and ExplosionBrightspot:IsA("ParticleEmitter") then
            ExplosionBrightspot.Color = ColorSequence.new(Color3.fromHSV(v3, 0.5, v6))
            return
        end

        return
    end

    if v4 and v4:IsA("ParticleEmitter") then
        v4.Color = a3
    end

    if v5 and v5:IsA("ParticleEmitter") then
        v5.Color = a3
    end

    local Keypoints = a3.Keypoints
    v3 = #Keypoints

    for i = 1, v3 do
        v1, _, v2 = Keypoints[i].Value:ToHSV()
        Keypoints[i] = (ColorSequenceKeypoint.new(Keypoints[i].Time, Color3.fromHSV(v1, 0.5, v2)))
    end

    if ExplosionBrightspot and ExplosionBrightspot:IsA("ParticleEmitter") then
        ExplosionBrightspot.Color = ColorSequence.new(Keypoints)
    end
end

function u15.__newindex(a1, a2, a3) -- Line: 211; upvalues: u15 (val), u19 (val)
    local v1 = getmetatable(a1)

    if v1 == u15 and a3 ~= nil then
        if u19[a2] then
            v1 = rawget(a1, a2)
            rawset(a1, a2, a3)
            coroutine.wrap(u19[a2])(a1, v1, a3)
        end
    end
end

function u15:Destroy() -- Line: 220; upvalues: u14 (val)
    u14[self.RefIndex] = nil
    pcall(game.Destroy, self.Part)

    local v1 = #self.Bolts

    for i = 1, v1 do
        self.Bolts[i] = nil
    end
end

;(game:GetService("RunService")).Heartbeat:Connect(function() -- Line: 231; upvalues: u14 (val)
    local Attachment, Attachment1, v1, v2, v3

    for i, v in ipairs(u14) do
        v1 = workspace.DistributedGameTime - v.StartT
        Attachment = v.Attachment

        if v1 >= 0.7 then
            v:Destroy()
            return
        end

        v3 = #v.Bolts

        for i2 = 1, v3 do
            v2 = v.Bolts[i2]
            Attachment1 = v2.Attachment1
            Attachment1.WorldPosition = Attachment1.WorldPosition
                + (v2.Velocity or Vector3.new(0, 0, 0))
        end
    end
end)

local v1 = {
    __newindex = function(a1, a2, a3) -- Line: 244; upvalues: u15 (val)
        if type(a3) == "table"
            and getmetatable(a3) ~= nil
            and getmetatable(a3).__index == u15 then
            task.delay(
                0.2,
                function() -- Line: 246; upvalues: a3 (val)
                    for i, v in ipairs(a3.Attachment:GetDescendants()) do
                        if v:IsA("ParticleEmitter") then
                            v.Enabled = false
                        end
                    end

                    task.wait(0.5)
                    a3:Destroy()
                end
            )
        end
    end,
}
setmetatable(u14, v1)

return u15