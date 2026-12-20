-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["SpecialCamoRunner.local 2"]
-- Decompile time: 3.87 ms

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SpecialCamo = require(ReplicatedStorage:WaitForChild("SpecialCamo"))
local u21 = {}

local function refresh(a1, a2) -- Line: 9; upvalues: SpecialCamo (val)
    a2.dirty = false
    a2.camo = a1:GetAttribute(SpecialCamo.ATTRIBUTE)

    table.clear(a2.parts)

    if not SpecialCamo.isAnimated(a2.camo) then
        return
    end

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and v.MaterialVariant == a2.camo then
            table.insert(a2.parts, v)
        end
    end
end

local function track(a1) -- Line: 33; upvalues: u21 (val), SpecialCamo (val)
    if u21[a1] then
        return
    end

    local u3 = {dirty = true, parts = {}, conns = {}}
    u21[a1] = u3

    table.insert(
        u3.conns,
        (a1.DescendantAdded:Connect(function() -- Line: 41; upvalues: u3 (val)
            u3.dirty = true
        end))
    )

    table.insert(
        u3.conns,
        ((a1:GetAttributeChangedSignal(SpecialCamo.ATTRIBUTE)):Connect(function() -- Line: 48; upvalues: u3 (val)
            u3.dirty = true
        end))
    )
end

for i, v in ipairs(CollectionService:GetTagged(SpecialCamo.TAG)) do
    track(v)
end

;(CollectionService:GetInstanceAddedSignal(SpecialCamo.TAG)):Connect(track)

;(CollectionService:GetInstanceRemovedSignal(SpecialCamo.TAG)):Connect(function(a1) -- Line: 21; upvalues: u21 (val)
    local v1 = u21[a1]

    if not v1 then
        return
    end

    for i, v in ipairs(v1.conns) do
        v:Disconnect()
    end

    u21[a1] = nil
end)

RunService.Heartbeat:Connect(function() -- Line: 61; upvalues: u21 (val), refresh (val), SpecialCamo (val)
    local v1, v2

    if next(u21) == nil then
        return
    end

    local ServerTimeNow = workspace:GetServerTimeNow()

    for k, v in pairs(u21) do
        if v.dirty then
            refresh(k, v)
        end

        v2 = SpecialCamo.rainbow(v.camo, ServerTimeNow)

        if v2 then
            for i = #v.parts, 1, -1 do
                v1 = v.parts[i]

                if not v1.Parent then
                    table.remove(v.parts, i)
                else
                    v1.Color = v2
                end
            end
        end
    end
end)