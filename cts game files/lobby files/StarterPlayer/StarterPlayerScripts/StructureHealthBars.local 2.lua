-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["StructureHealthBars.local 2"]
-- Decompile time: 9.57 ms

local v1
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local u15 = ReplicatedStorage:WaitForChild("StructureHealthBar")
local u16 = {breakables = true, DestructibleObjects = true}
local u21 = Color3.fromRGB(0, 255, 0)
local u26 = Color3.fromRGB(255, 0, 0)
local u27 = {}

local function ownedByTeam(a1) -- Line: 15; upvalues: LocalPlayer (val)
    local creator = a1:FindFirstChild("creator")
    local Value = creator and creator.Value
    local v1 = false

    if Value ~= nil then
        v1 = Value.Team == LocalPlayer.Team
    end

    return v1
end

local function dropBar(a1) -- Line: 21
    if a1.bar then
        a1.bar:Destroy()

        a1.bar = nil
    end
end

local function refresh(a1) -- Line: 28; upvalues: u27 (val), LocalPlayer (val), u15 (val), u21 (val), u26 (val)
    local v1 = u27[a1]

    if not v1 then
        return
    end

    local PrimaryPart = a1.PrimaryPart
    local Attribute = a1:GetAttribute("Health")
    local Attribute_2 = a1:GetAttribute("TotalHealth")
    local v2 = false

    if PrimaryPart ~= nil then
        v2 = false

        if type(Attribute) == "number" then
            v2 = false

            if type(Attribute_2) == "number" then
                v2 = false

                if Attribute_2 > 0 then
                    v2 = false

                    if Attribute > 0 then
                        v2 = false

                        if Attribute / Attribute_2 < 0.95 then
                            local creator = a1:FindFirstChild("creator")
                            local Value = creator and creator.Value
                            v2 = false

                            if Value ~= nil then
                                v2 = Value.Team == LocalPlayer.Team
                            end
                        end
                    end
                end
            end
        end
    end

    if not v2 then
        if v1.bar then
            v1.bar:Destroy()

            v1.bar = nil
        end

        return
    end

    local bar = v1.bar

    if not bar or bar.Parent ~= PrimaryPart then
        if v1.bar then
            v1.bar:Destroy()

            v1.bar = nil
        end

        bar = u15:Clone()
        bar.StudsOffset = Vector3.new(0, a1:GetAttribute("hby") or 4.693818092346191, 0)
        bar.Parent = PrimaryPart
        v1.bar = bar
    end

    local v3 = Attribute / Attribute_2
    local h = bar.hb.h
    h.Size = UDim2.new(v3, 0, 1, 0)
    h.BackgroundColor3 = u21:Lerp(u26, 1 - v3)
end

local function untrack(a1) -- Line: 65; upvalues: u27 (val)
    local v1 = u27[a1]

    if not v1 then
        return
    end

    for i, v in ipairs(v1.conns) do
        v:Disconnect()
    end

    if v1.bar then
        v1.bar:Destroy()

        v1.bar = nil
    end

    u27[a1] = nil
end

local function track(a1) -- Line: 77; upvalues: u27 (val), refresh (val)
    if not u27[a1] and a1:IsA("Model") then
        local creator = a1:FindFirstChild("creator")

        if not creator then
            return
        end

        local v1 = {conns = {}}
        u27[a1] = v1

        table.insert(
            v1.conns,
            ((a1:GetAttributeChangedSignal("Health")):Connect(function()
                -- Line: 90
                -- upvalues: refresh (upval), a1 (val)
                refresh(a1)
            end))
        )

        table.insert(
            v1.conns,
            ((a1:GetAttributeChangedSignal("TotalHealth")):Connect(function()
                -- Line: 93
                -- upvalues: refresh (upval), a1 (val)
                refresh(a1)
            end))
        )

        table.insert(
            v1.conns,
            (creator.Changed:Connect(function() -- Line: 96; upvalues: refresh (upval), a1 (val)
                refresh(a1)
            end))
        )

        refresh(a1)
    end
end

local function onAdded(a1) -- Line: 103; upvalues: track (val)
    if a1:FindFirstChild("creator") then
        track(a1)
        return
    end

    local u8 = nil
    u8 = a1.ChildAdded:Connect(function(a1_2) -- Line: 110; upvalues: u8 (ref), track (upval), a1 (val)
        if a1_2.Name == "creator" then
            u8:Disconnect()
            track(a1)
        end
    end)

    task.delay(
        10,
        function() -- Line: 116; upvalues: u8 (ref)
            u8:Disconnect()
        end
    )
end

local function hookFolder(a1) -- Line: 121; upvalues: onAdded (val), untrack (val)
    for i, v in ipairs(a1:GetChildren()) do
        onAdded(v)
    end

    a1.ChildAdded:Connect(onAdded)
    a1.ChildRemoved:Connect(untrack)
end

for k in pairs(u16) do
    v1 = workspace:FindFirstChild(k)

    if v1 then
        hookFolder(v1)
    end
end

workspace.ChildAdded:Connect(function(a1) -- Line: 136; upvalues: u16 (val), hookFolder (val)
    if u16[a1.Name] and a1:IsA("Folder") then
        hookFolder(a1)
    end
end)

;(LocalPlayer:GetPropertyChangedSignal("Team")):Connect(function() -- Line: 142; upvalues: u27 (val), refresh (val)
    for k in pairs(u27) do
        refresh(k)
    end
end)