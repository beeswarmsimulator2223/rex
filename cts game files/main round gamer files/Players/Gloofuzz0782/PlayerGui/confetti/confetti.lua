-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.confetti.confetti.confetti
-- Decompile time: 6.77 ms

local Part
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local u17 = script.Parent:WaitForChild("frame")
local confetti = game.ReplicatedStorage:WaitForChild("confetti")
local u24 = {}
local v1 = Color3.fromRGB(255, 0, 0)
local v2 = Color3.fromRGB(255, 85, 0)
local v3 = Color3.fromRGB(255, 183, 0)
local v4 = Color3.fromRGB(255, 247, 0)
local v5 = Color3.fromRGB(153, 255, 0)
local v6 = Color3.fromRGB(26, 255, 0)
local v7 = Color3.fromRGB(0, 255, 170)
local v8 = Color3.fromRGB(0, 187, 255)
local v9 = Color3.fromRGB(0, 0, 255)
local v10 = Color3.fromRGB(157, 0, 255)
local v11 = Color3.fromRGB(255, 0, 251)
u24[1] = v1
u24[2] = v2
u24[3] = v3
u24[4] = v4
u24[5] = v5
u24[6] = v6
u24[7] = v7
u24[8] = v8
u24[9] = v9
u24[10] = v10
u24[11] = v11
u24[12] = Color3.fromRGB(255, 128, 244)
local u86 = Random.new()
u17.BackgroundTransparency = 1
local Camera = Instance.new("Camera")
Camera.FieldOfView = 50
Camera.CFrame = CFrame.new(Vector3.new(0, 0, 75), (Vector3.new(0, 0, 0)))
Camera.Parent = u17
u17.CurrentCamera = Camera
local u96 = 100
local u97 = 60

local function refreshBounds() -- Line: 62; upvalues: u17 (val), u97 (ref), u96 (ref)
    local AbsoluteSize = u17.AbsoluteSize
    local v1 = 0 < AbsoluteSize.Y and AbsoluteSize.X / AbsoluteSize.Y or 1.6
    u97 = 69.94614872324979
    u96 = 69.94614872324979 * v1
end

local AbsoluteSize = u17.AbsoluteSize
v6 = 0 < AbsoluteSize.Y and AbsoluteSize.X / AbsoluteSize.Y or 1.6
u97 = 69.94614872324979
u96 = 69.94614872324979 * v6

;(u17:GetPropertyChangedSignal("AbsoluteSize")):Connect(refreshBounds)

local function randomSize() -- Line: 73; upvalues: u86 (val)
    local v1 = u86:NextNumber(1.1, 2.6)
    local v2 = u86:NextNumber(1.1, 2.6)

    if (u86:NextNumber()) < 0.35 then
        v2 = v2 * u86:NextNumber(1.6, 2.6)
    end

    return (Vector3.new(v1, v2, 0.08))
end

local u127 = table.create(120)
local u130 = table.create(120)

local function launch(a1, a2, a3) -- Line: 85; upvalues: u86 (val), u24 (val)
    local v1 = u86:NextNumber(60, 108)
    local v2 = u86:NextNumber(-1.2566370614359172, 1.2566370614359172)
    local v3 = math.sin(v2) * v1
    local v4 = math.cos(v2) * v1
    a1.position = Vector3.new(a2, a3, (u86:NextNumber(-14, 14)))
    a1.velocity = Vector3.new(v3, v4, (u86:NextNumber(-8, 8)))
    a1.spin = Vector3.new(u86:NextNumber(-10, 10), u86:NextNumber(-10, 10), (u86:NextNumber(-10, 10)))
    a1.orientation = CFrame.Angles(u86:NextNumber(0, 6.283185307179586), u86:NextNumber(0, 6.283185307179586), u86:NextNumber(0, 6.283185307179586))
    a1.flutterPhase = u86:NextNumber(0, 6.283185307179586)
    a1.flutterFreq = u86:NextNumber(2, 5)
    a1.flutterAmp = u86:NextNumber(3, 8)
    a1.age = 0
    a1.active = true
    local part = a1.part
    v4 = u86:NextNumber(1.1, 2.6)
    v3 = u86:NextNumber(1.1, 2.6)

    if (u86:NextNumber()) < 0.35 then
        v3 = v3 * u86:NextNumber(1.6, 2.6)
    end

    part.Size = Vector3.new(v4, v3, 0.08)
    a1.part.Color = u24[u86:NextInteger(1, #u24)]
    a1.part.Transparency = 0
    a1.part.CFrame = (CFrame.new(a1.position)) * a1.orientation
end

local function step(a1, a2) -- Line: 116; upvalues: u97 (ref), u96 (ref)
    a1.age = a1.age + a2

    if 8 < a1.age then
        return false
    end

    a1.velocity = a1.velocity + Vector3.new(0, -34, 0) * a2
    a1.flutterPhase = a1.flutterPhase + a1.flutterFreq * a2
    local v1 = (math.sin(a1.flutterPhase)) * a1.flutterAmp
    local v2 = (math.cos(a1.flutterPhase)) * a1.flutterAmp * 0.4
    a1.velocity = a1.velocity + Vector3.new(v1 * a2, 0, v2 * a2)
    a1.velocity = a1.velocity * math.clamp(1 - 0.22 * a2, 0, 1)
    a1.position = a1.position + a1.velocity * a2
    a1.orientation = a1.orientation
        * CFrame.Angles(a1.spin.X * a2, a1.spin.Y * a2, a1.spin.Z * a2)

    if a1.position.Y < -u97 / 2 - 10 then
        return false
    end

    if not (a1.position.X < -u96 / 2 - 16) then
        local X = a1.position.X

        if not (u96 / 2 + 16 < X) then
            return true
        end
    end

    return false
end

for i = 1, 120 do
    Part = Instance.new("Part")
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Material = Enum.Material.Neon
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth
    Part.Transparency = 1
    Part.Parent = u17
    u127[i] = {active = false, part = Part}
    u130[i] = i
end

local function burst(a1, a2) -- Line: 153; upvalues: u96 (ref), u97 (ref), u130 (val), launch (val), u127 (val)
    local v1
    local X = a2 and a2.X or 0.5
    local Y = a2 and a2.Y or 1
    local v2 = (X - 0.5) * u96
    local v3 = (0.5 - Y) * u97

    for i = 1, a1 or 70 do
        v1 = table.remove(u130)

        if not v1 then
            break
        end

        launch(u127[v1], v2, v3)
    end
end

confetti.Event:Connect(burst)

;(game.ReplicatedStorage:WaitForChild("fireclientconfetti")).OnClientEvent:Connect(function(a1)
    -- Line: 168
    -- upvalues: burst (val)
    if a1 then
        script.Parent.sound:Play()
    end

    burst()
end)

RunService.RenderStepped:Connect(function(a1) -- Line: 176; upvalues: u127 (val), step (val), u130 (val)
    local v1
    local v2 = math.min(a1, 0.03333333333333333)

    for i = 1, 120 do
        v1 = u127[i]

        if v1.active then
            if not step(v1, v2) then
                v1.active = false
                v1.part.Transparency = 1

                table.insert(u130, i)
            else
                v1.part.CFrame = (CFrame.new(v1.position)) * v1.orientation
            end
        end
    end
end)