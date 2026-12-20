-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["Ghost.local 2"]
-- Decompile time: 6.81 ms

local v1
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Folder = Instance.new("Folder")
Folder.Name = "GhostPark"
Folder.Parent = game:GetService("ReplicatedStorage")
local u20 = {}
local u21 = {}

local function ownerOf(a1) -- Line: 19; upvalues: Players (val)
    local Attribute = a1:GetAttribute("QGhostOwner")

    if Attribute then
        return Players:FindFirstChild(Attribute)
    end

    local PlayerFromCharacter = Players:GetPlayerFromCharacter(a1)

    if PlayerFromCharacter then
        return PlayerFromCharacter
    end

    if string.sub(a1.Name, 1, 7) == "Chassis" then
        return Players:FindFirstChild((string.sub(a1.Name, 8)))
    end

    return nil
end

local function modeOf(a1) -- Line: 34; upvalues: ownerOf (val), LocalPlayer (val)
    local v1 = ownerOf(a1)
    local Attribute = a1:GetAttribute("QGhost")
        or v1 and v1:IsA("Player") and v1:GetAttribute("QGhost")

    if Attribute and v1 ~= LocalPlayer then
        if LocalPlayer:GetAttribute("zonky") then
            return "fade"
        end

        return "park"
    end

    return nil
end

local function setFade(a1, a2) -- Line: 43
    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") or v:IsA("Decal") then
            v.LocalTransparencyModifier = if not a2 then 0 else 0.7
        end
    end
end

local function check(a1) -- Line: 49; upvalues: u20 (val), u21 (val), modeOf (val), Folder (val), setFade (val)
    if not a1.Parent then
        u20[a1] = nil
        u21[a1] = nil

        return
    end

    local v1 = modeOf(a1)

    if v1 ~= "park" and u20[a1] then
        local v2 = u20[a1]
        u20[a1] = nil

        if a1.Parent == Folder and v2.Parent then
            a1.Parent = v2
        end
    end

    if v1 ~= "fade" and u21[a1] then
        u21[a1] = nil
        setFade(a1, false)
    end

    if v1 == "park" and a1.Parent ~= Folder then
        u20[a1] = a1.Parent
        a1.Parent = Folder

        return
    end

    if v1 == "fade" and not u21[a1] then
        u21[a1] = true
        setFade(a1, true)
    end
end

local function sweep() -- Line: 81; upvalues: check (val), Players (val), u20 (val), u21 (val), setFade (val)
    local v1

    for i, v in ipairs({"Vehicles", "VehiclesGarage"}) do
        v1 = workspace:FindFirstChild(v)

        if v1 then
            for i2, i3 in ipairs(v1:GetChildren()) do
                check(i3)
            end
        end
    end

    for i4, j in ipairs(Players:GetPlayers()) do
        if j.Character then
            check(j.Character)
        end
    end

    for k in pairs(u20) do
        check(k)
    end

    for k2 in pairs(u21) do
        if k2.Parent then
            setFade(k2, true)
        end

        check(k2)
    end
end

local function watchFolder(a1) -- Line: 103; upvalues: check (val)
    a1.ChildAdded:Connect(check)
end

for i, v in ipairs({"Vehicles", "VehiclesGarage"}) do
    v1 = workspace:FindFirstChild(v)

    if v1 then
        v1.ChildAdded:Connect(check)
    end
end

workspace.ChildAdded:Connect(function(a1) -- Line: 113; upvalues: check (val)
    if a1.Name == "Vehicles" or a1.Name == "VehiclesGarage" then
        a1.ChildAdded:Connect(check)
    end
end)

for i2, i3 in ipairs(Players:GetPlayers()) do
    i3.CharacterAdded:Connect(check)
    ;(i3:GetAttributeChangedSignal("QGhost")):Connect(sweep)
end

Players.PlayerAdded:Connect(function(a1) -- Line: 117; upvalues: check (val), sweep (val)
    a1.CharacterAdded:Connect(check)
    ;(a1:GetAttributeChangedSignal("QGhost")):Connect(sweep)
end)

;(LocalPlayer:GetAttributeChangedSignal("zonky")):Connect(sweep)

local u83 = 0
RunService.Heartbeat:Connect(function(a1) -- Line: 129; upvalues: u83 (ref), sweep (val)
    u83 = u83 + a1

    if u83 < 0.25 then
        return
    end

    u83 = 0
    sweep()
end)

sweep()