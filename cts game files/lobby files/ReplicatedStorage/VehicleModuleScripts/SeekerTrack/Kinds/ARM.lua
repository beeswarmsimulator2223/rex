-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.SeekerTrack.Kinds.ARM
-- Decompile time: 6.44 ms

local CollectionService = game:GetService("CollectionService")
local RadarBands = require(game.ReplicatedStorage.VehicleModuleScripts.RadarBands)
local v1 = {name = "ARM", needsRadar = false}
local u14 = nil
local u15 = true

local function resolveChassis(a1) -- Line: 13
    local Parent = a1.Parent

    while Parent do
        if Parent.Parent == workspace.Vehicles then
            break
        end

        Parent = Parent.Parent
    end

    return Parent
end

local function rebuild() -- Line: 21; upvalues: u14 (ref), CollectionService (val), u15 (ref)
    local Parent, v1
    u14 = {}

    for i, v in ipairs(CollectionService:GetTagged("radarsource")) do
        if v:IsA("BasePart") and v.Parent then
            v1 = {part = v}
            Parent = v.Parent

            while Parent do
                if Parent.Parent == workspace.Vehicles then
                    break
                end

                Parent = Parent.Parent
            end

            v1.chassis = Parent
            table.insert(u14, v1)
        end
    end

    u15 = false
end

;(CollectionService:GetInstanceAddedSignal("radarsource")):Connect(function() -- Line: 31; upvalues: u15 (ref)
    u15 = true
end)

;(CollectionService:GetInstanceRemovedSignal("radarsource")):Connect(function() -- Line: 32; upvalues: u15 (ref)
    u15 = true
end)

local function getRadars() -- Line: 34; upvalues: u15 (ref), u14 (ref), rebuild (val)
    if u15 or not u14 then
        rebuild()
    end

    return u14
end

local function calculateLockStrength(a1, a2, a3) -- Line: 39
    local v1 = math.max(a1, a3)
    return a2 * 21241 / (v1 * v1)
end

function v1.collectTargets(a1, a2, a3, a4, a5)
    -- Line: 44
    -- upvalues: u15 (ref), u14 (ref), rebuild (val), RadarBands (val)
    local Position, part, v1, v2, v3, v4
    local CONFIG = a1.CONFIG
    local ownChassis = a1.ownChassis
    local Attribute = a1.shell and a1.shell:GetAttribute("Band") or nil
    local _ipairs = ipairs

    if u15 or not u14 then
        rebuild()
    end

    for i, v in _ipairs(u14) do
        part = v.part

        if not part.Parent then
            u15 = true
        elseif v.chassis ~= ownChassis then
            if not ownChassis then
                if part:GetAttribute("Active") == true and RadarBands.matches(Attribute, part) then
                    Position = part.Position
                    v1 = Position - a2
                    v2 = v1:Dot(v1)

                    if a1.inFOV(Position, a2, a1.head.WorldCFrame.LookVector, v2)
                        and a1.visible(Position, a2, part, v.chassis, a3) then
                        v1 = math.sqrt(v2)
                        v4 = math.max(v1, CONFIG.MIN_DISTANCE)
                        v3 = a4 * 21241 / (v4 * v4)

                        if CONFIG.LOCK_THRESHOLD <= v3 then
                            table.insert(
                                a5,
                                {
                                    type = "radar",
                                    target = part,
                                    strength = v3,
                                    position = Position,
                                    distance = v1,
                                }
                            )
                        end
                    end
                end
            elseif not part:IsDescendantOf(ownChassis)
                and part:GetAttribute("Active") == true
                and RadarBands.matches(Attribute, part) then
                Position = part.Position
                v1 = Position - a2
                v2 = v1:Dot(v1)

                if a1.inFOV(Position, a2, a1.head.WorldCFrame.LookVector, v2)
                    and a1.visible(Position, a2, part, v.chassis, a3) then
                    v1 = math.sqrt(v2)
                    v4 = math.max(v1, CONFIG.MIN_DISTANCE)
                    v3 = a4 * 21241 / (v4 * v4)

                    if CONFIG.LOCK_THRESHOLD <= v3 then
                        table.insert(
                            a5,
                            {
                                type = "radar",
                                target = part,
                                strength = v3,
                                position = Position,
                                distance = v1,
                            }
                        )
                    end
                end
            end
        end
    end
end

function v1.acquisitionGate() -- Line: 79
    return true
end

function v1.runtimeGate() -- Line: 80
    return true
end

function v1.usesLOS() -- Line: 81
    return true
end

return v1