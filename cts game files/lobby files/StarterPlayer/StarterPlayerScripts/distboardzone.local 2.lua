-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["distboardzone.local 2"]
-- Decompile time: 5.35 ms

local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local practice_range_zone = workspace:WaitForChild("practice_range_zone")

local function insideZone(a1) -- Line: 8; upvalues: practice_range_zone (val)
    local v1 = practice_range_zone.CFrame:PointToObjectSpace(a1)
    local v2 = practice_range_zone.Size * 0.5
    local v3 = false

    if (math.abs(v1.X)) <= v2.X then
        v3 = false

        if (math.abs(v1.Y)) <= v2.Y then
            v3 = (math.abs(v1.Z)) <= v2.Z
        end
    end

    return v3
end

local u16 = nil

local function setBoard(a1, a2) -- Line: 16
    if a1:IsA("BillboardGui") then
        a1.Enabled = a2
    end
end

local function applyAll(a1) -- Line: 22; upvalues: CollectionService (val)
    for i, v in ipairs(CollectionService:GetTagged("distboard")) do
        if v:IsA("BillboardGui") then
            v.Enabled = a1
        end
    end
end

;(CollectionService:GetInstanceAddedSignal("distboard")):Connect(function(a1) -- Line: 28; upvalues: u16 (ref)
    if u16 ~= nil then
        local v1 = u16

        if a1:IsA("BillboardGui") then
            a1.Enabled = v1
        end
    end
end)

local function update() -- Line: 34; upvalues: practice_range_zone (val), u16 (ref), CollectionService (val)
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local v1 = practice_range_zone.CFrame:PointToObjectSpace(CurrentCamera.CFrame.Position)
    local v2 = practice_range_zone.Size * 0.5
    local v3 = false

    if (math.abs(v1.X)) <= v2.X then
        v3 = false

        if (math.abs(v1.Y)) <= v2.Y then
            v3 = (math.abs(v1.Z)) <= v2.Z
        end
    end

    if v3 ~= u16 then
        u16 = v3

        for i, v in ipairs(CollectionService:GetTagged("distboard")) do
            if v:IsA("BillboardGui") then
                v.Enabled = v3
            end
        end
    end
end

local CurrentCamera = workspace.CurrentCamera

if CurrentCamera then
    local v1 = practice_range_zone.CFrame:PointToObjectSpace(CurrentCamera.CFrame.Position)
    local v2 = practice_range_zone.Size * 0.5
    local v3 = false

    if (math.abs(v1.X)) <= v2.X then
        v3 = false

        if (math.abs(v1.Y)) <= v2.Y then
            v3 = (math.abs(v1.Z)) <= v2.Z
        end
    end

    if v3 ~= u16 then
        u16 = v3

        for i, v in ipairs(CollectionService:GetTagged("distboard")) do
            if v:IsA("BillboardGui") then
                v.Enabled = v3
            end
        end
    end
end

RunService.RenderStepped:Connect(update)